# ST機の効果音を作る（すべて合成。あとで好きな音に差し替えてよい）
#   python3 make_st_se.py [作る音の名前 ...]   … 名前を省くと全部作る（例: python3 make_st_se.py se_st_bonus se_st_critical）
#
# 参考にした動画の音を分析して分かった「気持ちよく感じる音」の作り（すべてオリジナルの音で再現している）
#   1. 大きな一撃の直前に、20〜60ミリ秒の完全な無音（息を止める間）→ 全部の帯域がいっせいに鳴る
#   2. 高い音から一気に落ちる「ピュン」（約 11000Hz → 1000Hz を 0.25秒で）
#   3. 重低音の連打: 1秒に約8回、1発ごとに 250Hz → 90Hz へ音程が落ちる低い打音。だんだん速くなって一撃へ
#   4. プチュン: 一瞬の高い音が落ちて、そのまま無音（画面が消える）
#   5. フリーズ前は、音程が下がりながら消えていく（電源が落ちるような音）→ 1秒近い無音
#   6. どの音もかなり大きく、つぶれるくらいまで音圧を上げてある（参考の録音は平均 -4〜-7dB）
import numpy as np, wave, subprocess, os, sys
from scipy.signal import butter, sosfilt, fftconvolve

SR = 44100
ONLY = set(sys.argv[1:])

# ---------------------------------------------------------------------------
# 基本の道具
# ---------------------------------------------------------------------------
def t(d): return np.arange(int(SR * d)) / SR
def z(d): return np.zeros(int(SR * d))
def env(x, a=0.005, r=0.3):
    n = len(x); e = np.ones(n); na = int(SR * a)
    if na: e[:na] = np.linspace(0, 1, na)
    e *= np.exp(-np.arange(n) / SR / r); return x * e
def noise(d, seed=0): return np.random.default_rng(seed).uniform(-1, 1, int(SR * d))   # 音ごとに種を変える（ほかの音を作り直しても変わらない）
def bp(x, lo, hi, o=2): return sosfilt(butter(o, [lo, min(hi, SR / 2 - 200)], 'bandpass', fs=SR, output='sos'), x)
def hpf(x, f, o=2): return sosfilt(butter(o, f, 'highpass', fs=SR, output='sos'), x)
def lpf(x, f, o=2): return sosfilt(butter(o, f, 'lowpass', fs=SR, output='sos'), x)
def place(dst, src, at, gain=1.0):
    n0 = int(at * SR); n = min(len(src), len(dst) - n0)
    if n > 0: dst[n0:n0 + n] += src[:n] * gain
def gap(x, at, d):   # 無音にする（一撃の前の「間」）
    a, b = int(at * SR), int((at + d) * SR); x[a:b] = 0; return x
def sweep(f0, f1, d, curve='exp'):
    tt = t(d)
    f = f0 * (f1 / f0) ** (tt / d) if curve == 'exp' else f0 + (f1 - f0) * (tt / d) ** curve
    return np.sin(2 * np.pi * np.cumsum(f) / SR)
def chirp(f0, f1, d, shape=2.0): return sweep(f0, f1, d, shape)
def saw(f, d, det=1.0):
    return 2 * ((t(d) * f * det + np.random.default_rng(int(f * 10)).uniform()) % 1) - 1
def chord(freqs, d, cutoff=3000, detune=(0.994, 1.0, 1.006)):
    return lpf(sum(saw(f, d, k) for f in freqs for k in detune) / (len(freqs) * len(detune)) * 3, cutoff)
def bell(fr, d, r=0.25):
    tt = t(d); return env(np.sin(2 * np.pi * fr * tt) + 0.35 * np.sin(2 * np.pi * fr * 2.76 * tt) * np.exp(-tt / 0.08), 0.001, r)
def hz(note):   # 'D4' → 周波数
    names = {'C': 0, 'C#': 1, 'Db': 1, 'D': 2, 'D#': 3, 'Eb': 3, 'E': 4, 'F': 5, 'F#': 6, 'G': 7, 'G#': 8, 'Ab': 8, 'A': 9, 'A#': 10, 'Bb': 10, 'B': 11}
    m = 12 * (int(note[-1]) + 1) + names[note[:-1]]; return 440 * 2 ** ((m - 69) / 12)
def reverb(x, sec=1.2, wet=0.25, seed=50):
    n = int(sec * SR); ir = np.random.default_rng(seed).normal(0, 1, n) * np.exp(-np.arange(n) / SR * 6.9 / sec)
    ir = lpf(ir, 6000); ir /= np.sqrt(np.sum(ir ** 2))
    return x + fftconvolve(x, ir)[:len(x)] * wet

# ---------------------------------------------------------------------------
# 部品（重低音・ピュン・一撃・連打・合唱）
# ---------------------------------------------------------------------------
def sub_hit(f0=180, f1=45, d=1.0, r=0.45, drive=2.2):
    """重低音の一撃: 音程が一気に落ちる正弦波 ＋ 倍音（歪ませて、小さいスピーカーでも聞こえるように）"""
    tt = t(d); f = f1 + (f0 - f1) * np.exp(-tt * 22)
    ph = 2 * np.pi * np.cumsum(f) / SR
    x = np.sin(ph) + 0.35 * np.sin(2 * ph) + 0.15 * np.sin(3 * ph)
    return np.tanh(x * drive) * np.exp(-tt / r) * np.minimum(1, tt / 0.002) * np.minimum(1, (d - tt) / 0.06)
def zap(f0=11000, f1=900, d=0.28, r=0.12):
    """高いところから一気に落ちる「ピュン」"""
    tt = t(d); return sweep(f0, f1, d) * np.exp(-tt / r) * np.minimum(1, tt / 0.003)
def crash(d=1.6, r=0.5, seed=11):
    tt = t(d); x = hpf(noise(d, seed), 3500)
    ring = sum(np.sin(2 * np.pi * f * tt) for f in [3300, 4720, 6150, 8020]) * 0.06
    return (x + ring) * np.exp(-tt / r) * np.minimum(1, tt / 0.002)
def transient(d=0.08, seed=12):
    """一撃の頭の「パンッ」（広い帯域のノイズを短く）"""
    return env(bp(noise(d, seed), 400, 12000), 0.0005, 0.018)
def slam(d=2.2, sub=(170, 42), bright=1.0, stab=None, seed=13):
    """全部いっせいに鳴る一撃: 重低音 ＋ パンッ ＋ シンバル ＋ ピュン ＋（あれば）和音のひと打ち"""
    x = z(d)
    place(x, sub_hit(sub[0], sub[1], min(d, 1.6), 0.55), 0, 1.3)
    place(x, transient(0.1, seed), 0, 1.0)
    place(x, crash(min(d, 2.0), 0.6, seed), 0, 0.45 * bright)
    place(x, zap(11000, 900, 0.3, 0.13), 0.005, 0.35 * bright)
    if stab:
        c = chord([hz(n) for n in stab], min(d, 1.8), 4500)
        place(x, np.tanh(env(c, 0.003, 0.5) * 2.5), 0, 0.55)
    return x
def bass_roll(d=0.9, start_gap=0.13, end_gap=0.05, f0=250, f1=90):
    """重低音の連打（だんだん速くなる）。最後の一撃は呼ぶ側で足す"""
    x = z(d); at = 0.0; g = start_gap; k = 0
    while at < d - 0.02:
        place(x, sub_hit(f0, f1, 0.16, 0.06, 2.6), at, 0.55 + 0.45 * at / d)
        place(x, env(bp(noise(0.03, 20 + k), 1500, 6000), 0.0005, 0.006), at, 0.25)
        at += g; g = max(end_gap, g * 0.88); k += 1
    return x
def riser(d, f0=300, f1=8000, seed=30):
    """上がっていくノイズ（短い区切りごとにフィルタを変えてつなぐ）"""
    n = int(SR * d); out = np.zeros(n); src = noise(d, seed); step = 1024
    for i in range(0, n, step):
        k = i / n; fc = f0 * (f1 / f0) ** k
        y = bp(src[max(0, i - 2048):i + step], fc * 0.7, fc * 1.4)[-min(step, n - i):]
        out[i:i + len(y)] = y * (0.15 + k)
    return out
def reverse_swell(d=0.6, seed=31):
    """逆再生のシンバル（だんだん大きくなって一撃につながる）"""
    return crash(d, d * 0.35, seed)[::-1]
def choir(notes, d, bright=1800, a=0.08, r=0.6):
    """合唱のような和音（ノコギリ波を声の帯域で強調）"""
    tt = t(d); x = z(d); vib = 1 + 0.005 * np.sin(2 * np.pi * 5.3 * tt)
    for n_ in notes:
        f = hz(n_)
        for det in (-0.07, 0, 0.07):
            x += 2 * ((np.cumsum(f * 2 ** (det / 12) * vib) / SR + 0.3 * det) % 1) - 1
    x = lpf(x / (len(notes) * 3), bright)
    x = bp(x, 450, 950) * 1.3 + bp(x, 1000, 1500) * 0.7 + x * 0.3
    return x * np.minimum(1, tt / a) * np.minimum(1, (d - tt) / r)
def sparkle(d=1.2, start=0.0, notes=(1175, 1480, 1760, 2349, 2960, 3520, 4699), step=0.045, gain=0.3):
    x = z(d)
    for k, fr in enumerate(notes): place(x, bell(fr, 0.6, 0.22), start + k * step, gain)
    return x
def puchun():
    """プチュン: 一瞬の高い音が落ちて、そのまま消える（0.09秒）"""
    x = z(0.09)
    place(x, sweep(3200, 70, 0.07) * np.exp(-t(0.07) / 0.035), 0, 0.9)
    place(x, env(bp(noise(0.02, 40), 2000, 10000), 0.0003, 0.004), 0, 0.6)
    return x

# ---------------------------------------------------------------------------
# 仕上げ: 低すぎる音を切る → ソフトクリップで音圧を上げる → そろえて mp3
#   punch = 音圧の上げ方（1 = そのまま、2〜3 = 参考の動画のように、つぶれるくらい）
# ---------------------------------------------------------------------------
def save(name, x, gain=0.9, punch=1.0):
    if ONLY and name not in ONLY: return
    x = hpf(np.asarray(x, dtype=float), 28)
    x = x / (np.max(np.abs(x)) + 1e-9)
    if punch > 1: x = np.tanh(x * punch) / np.tanh(punch)
    x = x / (np.max(np.abs(x)) + 1e-9) * gain
    x[-int(0.03 * SR):] *= np.linspace(1, 0, int(0.03 * SR))   # 終わりで切れないように
    st = np.stack([x, x], 1); pcm = (st * 32767).astype(np.int16)
    with wave.open(name + '.wav', 'wb') as w:
        w.setnchannels(2); w.setsampwidth(2); w.setframerate(SR); w.writeframes(pcm.tobytes())
    subprocess.run(['ffmpeg', '-v', 'error', '-y', '-i', name + '.wav', '-codec:a', 'libmp3lame', '-b:a', '160k', name + '.mp3'], check=True)
    os.remove(name + '.wav')
    rms = 20 * np.log10(np.sqrt(np.mean(x ** 2)) + 1e-9)
    print(f'{name:18s} {len(x) / SR:4.1f}s  rms {rms:5.1f}dB')

# ===========================================================================
# 勝利の演出・フリーズの部品
# ===========================================================================
# 叩き潰せの1文字: 重低音の一撃 ＋ 頭のパンッ ＋ 短い残響
x = z(0.9); place(x, sub_hit(200, 48, 0.9, 0.3, 2.8), 0, 1.2); place(x, transient(0.08, 1), 0, 0.9)
place(x, env(bp(noise(0.5, 2), 200, 1800), 0.001, 0.05), 0, 0.5)
save('se_st_kanji', reverb(x, 0.9, 0.2), 0.95, 2.2)

# 白く光る: 上がっていくシュワー
d = t(0.5); sw = hpf(noise(0.5, 3), 600) * np.linspace(0.2, 1, len(d))
tone = np.sin(2 * np.pi * np.cumsum(400 + 2600 * d / 0.5) / SR) * 0.3
save('se_st_flash', (sw + tone) * np.linspace(1, 0, len(d)) ** 0.5, 0.7)

# 一刀両断（画面が裂ける）: 40ms の間 → 重低音 ＋ 高いところから落ちるピュン（11k→1k） ＋ 金属の響き ＋ 裂ける音
x = z(1.8)
place(x, slam(1.8, sub=(160, 40), bright=0.8), 0.04, 1.0)
place(x, zap(11000, 1000, 0.35, 0.16), 0.08, 0.7)                      # 少し遅れて、もう一本のピュン（参考の音と同じ並び）
ring = sum(np.sin(2 * np.pi * fr * t(1.4)) * a for fr, a in [(2100, 1), (3350, 0.6), (5200, 0.35)])
place(x, env(ring, 0.001, 0.4), 0.04, 0.25)
place(x, env(bp(noise(0.6, 4), 800, 7000), 0.002, 0.12), 0.05, 0.6)
save('se_st_slash', gap(x, 0, 0.04), 0.95, 2.5)

# 文字が1つ組み上がる: 金属のカキン
d = t(0.35)
clang = sum(np.sin(2 * np.pi * fr * d) * a for fr, a in [(880, 1), (1320, 0.5), (2640, 0.3)])
save('se_st_letter', env(clang, 0.001, 0.12) + env(hpf(noise(0.35, 5), 3000), 0.001, 0.01) * 0.5, 0.7)

# 暗転のあとの爆発: 間 → 一撃 ＋ 低いうなりの残り
x = z(2.2); place(x, slam(2.2, sub=(150, 36), stab=['D3', 'A3', 'D4', 'F#4']), 0.04, 1.0)
place(x, env(lpf(noise(2.0, 6), 200), 0.01, 0.8), 0.04, 0.6)
save('se_st_burst', gap(reverb(x, 1.4, 0.2), 0, 0.04), 0.95, 2.4)

# ガラスが割れる
x = env(hpf(noise(1.1, 7), 3000), 0.001, 0.25); r7 = np.random.default_rng(7)
for k in range(18):
    st = r7.uniform(0.02, 0.8); fr = r7.uniform(2500, 7000)
    place(x, env(np.sin(2 * np.pi * fr * t(0.15)), 0.001, 0.04), st, 0.5)
place(x, sub_hit(140, 50, 0.4, 0.12), 0, 0.5)
save('se_st_glass', x, 0.9, 1.5)

# カウントダウン（3・2・1）: 重いドン＋高い打音
x = z(0.8); place(x, sub_hit(160, 40, 0.8, 0.3, 2.6), 0, 1); place(x, env(np.sin(2 * np.pi * 1500 * t(0.2)), 0.001, 0.05), 0, 0.4)
save('se_st_count', x, 0.9, 1.8)

# オーバーキルの上乗せ: キラキラ上がる3音
x = z(0.6)
for k, fr in enumerate([1046, 1318, 1568, 2093]):
    place(x, env(np.sin(2 * np.pi * fr * t(0.4)) + 0.3 * np.sin(2 * np.pi * fr * 2 * t(0.4)), 0.002, 0.15), k * 0.07)
save('se_st_add', x, 0.7)

# フリーズ中の低いうなり（3秒）
d = t(3.0)
drone = np.sin(2 * np.pi * 42 * d) + 0.5 * np.sin(2 * np.pi * 63.5 * d) + 0.3 * lpf(noise(3.0, 8), 60) * 8
save('se_st_rumble', drone * np.minimum(1, d / 0.8) * np.minimum(1, (3.0 - d) / 0.6), 0.8)

# ===========================================================================
# 期待度の演出
# ===========================================================================
# プレミア音「キュイン」: 重低音の一撃と一緒に、ゆれながら一気に上がって、きらきら残る
d = 1.6; tt = t(d); x = z(d)
vib = 1 + 0.02 * np.sin(2 * np.pi * 18 * tt)
fk = np.where(tt < 0.2, 900 * (4600 / 900) ** (tt / 0.2), 4600) * vib
ky = np.sin(2 * np.pi * np.cumsum(fk) / SR) + 0.4 * np.sin(2 * np.pi * np.cumsum(fk * 1.5) / SR)
place(x, ky * np.exp(-np.maximum(0, tt - 0.2) / 0.45) * np.minimum(1, tt / 0.01), 0, 0.6)
place(x, sub_hit(220, 55, 0.9, 0.35), 0, 0.9)
place(x, sparkle(1.4, 0.15, (2349, 2960, 3520, 4699, 5920), 0.05, 0.25), 0)
save('se_st_kyuin', x, 0.9, 2.0)

# 擬似連（リールが回り直す）: 低いうなりが上がる「ギュイーン」
d = 0.9; tt = t(d); f = 70 + 260 * (tt / d) ** 1.6
g1 = np.sin(2 * np.pi * np.cumsum(f) / SR); g2 = np.sign(np.sin(2 * np.pi * np.cumsum(f * 2.01) / SR)) * 0.3
save('se_st_giji', np.tanh((g1 + g2) * 2) * np.minimum(1, tt / 0.05) * np.minimum(1, (d - tt) / 0.1), 0.8)

# 第3停止のカットイン「ジャキン」: 間 → 金属 ＋ ピュン ＋ 重低音
d = 0.9; x = z(d)
metal = sum(np.sin(2 * np.pi * fr * t(0.6)) * a for fr, a in [(1200, 1), (1830, 0.7), (2950, 0.5), (4400, 0.3)])
place(x, env(metal, 0.001, 0.12), 0.03, 0.7); place(x, transient(0.06, 9), 0.03, 0.9)
place(x, zap(9000, 1200, 0.2, 0.08), 0.03, 0.45); place(x, sub_hit(190, 60, 0.6, 0.18), 0.03, 0.9)
save('se_st_cutin', gap(x, 0, 0.03), 0.9, 2.0)

# カウントダウンの「コッ」（残り3G〜）
d = 0.25; tt = t(d)
save('se_st_tick', env(np.sin(2 * np.pi * 1600 * tt) + 0.4 * np.sin(2 * np.pi * 3200 * tt), 0.001, 0.03) + env(np.sin(2 * np.pi * 220 * tt), 0.001, 0.06) * 0.5, 0.6)

# レバーを引いた瞬間の光（予告）「シュイン」
d = 0.5; tt = t(d)
save('se_st_flashin', chirp(2400, 600, d, 0.7) * np.exp(-tt / 0.18) * 0.6 + env(hpf(noise(d, 10), 3000), 0.001, 0.05) * 0.5, 0.7)

# チャンスアップ（青）: 「ピロリン↑」 ＋ 軽い重低音
x = z(0.8)
for k, fr in enumerate([1318.5, 1661.2, 1975.5]): place(x, bell(fr, 0.5, 0.18), k * 0.055, 0.6)
place(x, sub_hit(200, 70, 0.4, 0.1), 0, 0.5)
save('se_st_up1', x, 0.85, 1.6)

# チャンスアップ（緑）: 4音でもっと高く ＋ 打音
x = z(1.0)
for k, fr in enumerate([1568, 1975.5, 2349.3, 3136]): place(x, bell(fr, 0.55, 0.2), k * 0.05, 0.6)
place(x, sub_hit(200, 60, 0.6, 0.15), 0, 0.8); place(x, transient(0.06, 14), 0, 0.5)
place(x, env(chord([783.99, 987.77, 1174.66], 0.5, 5000), 0.002, 0.15), 0.2, 0.3)
save('se_st_up2', x, 0.9, 1.8)

# チャンスアップ（赤）: 間 → 一撃 ＋ 速い5音 ＋ 歪んだ和音
x = z(1.5)
place(x, slam(1.5, sub=(170, 42), stab=['D3', 'A3', 'D4', 'A4'], bright=0.7), 0.03, 1.0)
place(x, sparkle(1.2, 0.07, (1174.7, 1480, 1760, 2349.3, 2960), 0.04, 0.4), 0)
save('se_st_up3', gap(x, 0, 0.03), 0.95, 2.4)

# チャンス！（つばぜり合いの赤オーラ）: 重低音の連打で上がって → 間 → 大きな和音の一撃
x = z(1.9)
place(x, bass_roll(0.5, 0.11, 0.05), 0, 0.8)
place(x, riser(0.5, 300, 9000), 0, 0.5)
place(x, slam(1.4, sub=(170, 40), stab=['D3', 'F#3', 'A3', 'D4', 'A4']), 0.54, 1.0)
save('se_st_chance', gap(x, 0.5, 0.04), 0.95, 2.6)

# バトル突入: 太鼓の2連打 → 間 → 金属の「シャキン」とピュン ＋ 低い金管
x = z(2.0)
place(x, sub_hit(150, 45, 0.5, 0.15), 0.0, 0.9); place(x, sub_hit(150, 45, 0.5, 0.15), 0.16, 1.0)
place(x, slam(1.7, sub=(170, 38), bright=0.9), 0.36, 1.0)
ring = sum(np.sin(2 * np.pi * fr * t(1.0)) * a for fr, a in [(2100, 1), (3350, 0.6), (5200, 0.35)])
place(x, env(ring, 0.001, 0.3), 0.36, 0.3)
br = chord([hz('D2'), hz('A2'), hz('D3'), hz('A3')], 1.4, 900); swl = np.minimum(1, t(1.4) / 0.2) * np.exp(-t(1.4) / 0.8)
place(x, np.tanh(br * swl * 2), 0.38, 0.6)
save('se_st_battlein', gap(x, 0.32, 0.04), 0.95, 2.4)

# ===========================================================================
# 当たりの音（脳汁の音）
# ===========================================================================
# 対応役（弱点を突いた）。画面の流れ（st_anime.js の critical）に合わせて1本の音にしてある
#   0.0 時間が止まる「キィン」 → 0.65 宝石が砕ける（間 → 一撃） → 0.9〜1.42 重低音の連打 → 1.45 CRITICAL の一撃 → 2.05 斬る
x = z(3.2)
ring = sum(np.sin(2 * np.pi * fr * t(0.8)) * a for fr, a in [(1760, 1), (2637, 0.7), (3520, 0.5), (5274, 0.3)])
place(x, env(ring, 0.001, 0.25), 0, 0.5); place(x, reverse_swell(0.6, 60), 0.05, 0.6)
place(x, sub_hit(200, 50, 0.6, 0.2), 0.65, 1.0); place(x, transient(0.08, 61), 0.65, 0.9)
r62 = np.random.default_rng(62)
for k in range(14): place(x, env(np.sin(2 * np.pi * r62.uniform(2500, 7000) * t(0.12)), 0.001, 0.035), 0.66 + r62.uniform(0, 0.2), 0.3)
place(x, env(hpf(noise(0.4, 63), 3000), 0.001, 0.1), 0.65, 0.6)
place(x, bass_roll(0.52, 0.12, 0.045), 0.9, 0.9)
place(x, slam(1.0, sub=(180, 40), stab=['D3', 'A3', 'D4', 'F#4', 'A4']), 1.45, 1.1)
place(x, sparkle(0.8, 0.05, (1760, 2349, 2960, 3520, 4699), 0.04, 0.3), 1.45)
place(x, slam(1.15, sub=(160, 40), bright=0.9), 2.05, 1.0)
place(x, zap(11000, 900, 0.35, 0.15), 2.08, 0.5)
x = gap(gap(gap(reverb(x, 1.2, 0.18), 0.62, 0.03), 1.42, 0.03), 2.02, 0.03)
save('se_st_critical', x, 0.95, 2.6)

# ボーナス確定（7を揃えろ）: 重低音の連打 → 間 → 大きな一撃（D の明るい和音）→ 合唱ときらきらが上がって残る
x = z(3.2)
place(x, bass_roll(0.6, 0.12, 0.045), 0, 0.9); place(x, riser(0.6, 400, 9000, 70), 0, 0.45)
place(x, slam(2.6, sub=(170, 38), stab=['D3', 'A3', 'D4', 'F#4', 'A4', 'D5']), 0.65, 1.15)
place(x, choir(['D4', 'F#4', 'A4', 'D5'], 2.4, 2200, 0.05, 0.9), 0.65, 0.5)
place(x, sparkle(2.0, 0.1, (1175, 1480, 1760, 2349, 2960, 3520, 4699, 5920), 0.05, 0.3), 0.65)
save('se_st_bonus', gap(reverb(x, 1.6, 0.22), 0.61, 0.04), 0.95, 2.6)

# フリーズ: プチュン → 電源が落ちるように音程が下がって消える → 無音
x = z(2.0)
place(x, puchun(), 0, 1.0)
d = 1.1; tt = t(d); fdn = 520 * (40 / 520) ** (tt / d)
pd = (np.sign(np.sin(2 * np.pi * np.cumsum(fdn) / SR)) * 0.3 + np.sin(2 * np.pi * np.cumsum(fdn * 0.5) / SR)) * np.exp(-tt / 0.45)
place(x, lpf(pd, 2000), 0.12, 0.8)
place(x, sub_hit(120, 30, 1.2, 0.5), 0.12, 0.6)
save('se_st_freezein', x, 0.9, 1.8)

# オーバーキル（OVERKILL の文字）: 間 → 一撃 ＋ 合唱の和音 ＋ 金属の響き
x = z(2.6)
place(x, slam(2.4, sub=(180, 36), stab=['G2', 'D3', 'G3', 'Bb3', 'D4']), 0.04, 1.1)
place(x, choir(['G3', 'Bb3', 'D4', 'G4'], 2.2, 1800, 0.03, 0.8), 0.04, 0.55)
ring = sum(np.sin(2 * np.pi * fr * t(1.6)) * a for fr, a in [(1568, 1), (2349, 0.6), (3136, 0.4)])
place(x, env(ring, 0.002, 0.5), 0.04, 0.25)
save('se_st_overkill', gap(reverb(x, 1.6, 0.25), 0, 0.04), 0.95, 2.6)

# 枚数の発表: 間 → 一撃 ＋ 明るい和音（D → E♭ → D の大きな和音）＋ きらきら上がる
x = z(2.8)
place(x, slam(2.6, sub=(170, 38)), 0.03, 1.2)
st1 = chord([hz('D3'), hz('F#3'), hz('A3'), hz('D4')], 0.2, 3500); place(x, np.tanh(env(st1, 0.003, 0.1) * 2), 0.03, 0.4)
st2 = chord([hz('Eb3'), hz('G3'), hz('Bb3'), hz('Eb4')], 0.2, 3500); place(x, np.tanh(env(st2, 0.003, 0.1) * 2), 0.2, 0.4)
big = chord([hz('D3'), hz('F#3'), hz('A3'), hz('D4'), hz('F#4')], 2.0, 4500); place(x, np.tanh(env(big, 0.01, 0.9) * 2), 0.38, 0.5)
place(x, slam(1.6, sub=(150, 40), bright=0.6), 0.38, 0.7)
place(x, sparkle(1.6, 0.42, (1175, 1480, 1760, 2349, 2960, 3520), 0.05, 0.3), 0)
save('se_st_rwwin', gap(reverb(x, 1.5, 0.2), 0, 0.03), 0.95, 2.4)

# ===========================================================================
# 枚数決定ゾーン
# ===========================================================================
# 始まり: 低いうなりから上がっていく「ためる」音（1.6秒）
d = 1.6; x = z(d); tt = t(d)
x += riser(d, 300, 6000, 80) * 0.7
x += np.sin(2 * np.pi * np.cumsum(55 + 165 * (tt / d) ** 2) / SR) * 0.6 * np.minimum(1, tt / 0.3)
x += chirp(220, 1760, d, 2.2) * 0.25 * (tt / d)
for k in range(10):   # だんだん速くなる打音
    at = d * (1 - (1 - k / 10) ** 0.6) * 0.92; place(x, env(np.sin(2 * np.pi * 1200 * t(0.05)), 0.001, 0.01), at, 0.25 + k * 0.04)
x *= np.minimum(1, (d - tt) / 0.05)
save('se_st_rwcharge', x, 0.8)

# 斬る・連打の一発「ズバッ」
d = 0.32; x = z(d)
x += env(bp(noise(d, 81), 1500, 9000), 0.001, 0.05) * 0.9
x += sub_hit(180, 60, d, 0.08) * 0.8
x += env(np.sin(2 * np.pi * 2600 * t(d)) + 0.5 * np.sin(2 * np.pi * 3900 * t(d)), 0.001, 0.04) * 0.25
save('se_st_rwhit', x, 0.85, 1.5)

# 顎がかみつく「ガチン！バキッ」
d = 0.7; x = z(d)
place(x, sub_hit(120, 45, 0.5, 0.15), 0, 1.0)
place(x, env(bp(noise(0.3, 82), 300, 3000), 0.001, 0.03), 0, 0.9)
metal = sum(np.sin(2 * np.pi * fr * t(0.4)) * a for fr, a in [(620, 1), (1450, 0.6), (2310, 0.4)])
place(x, env(metal, 0.001, 0.08), 0.0, 0.5)
r83 = np.random.default_rng(83)
for k in range(9): place(x, env(hpf(noise(0.04, 84 + k), 2500), 0.001, 0.012), 0.05 + k * 0.025 + r83.uniform(0, 0.01), 0.6 - k * 0.04)
save('se_st_rwbite', x, 0.9, 1.6)

# ===========================================================================
# リブートゲート・黒曜モード・神域ラッシュ
# ===========================================================================
# プチュン（画面が消える）
x = z(0.4); place(x, puchun(), 0, 1)
save('se_st_puchun', x, 0.9)

# 重低音の連打 → 一撃（大きな当たりの前ぶれに）
x = z(1.8); place(x, bass_roll(0.85, 0.13, 0.04), 0, 1.0); place(x, riser(0.85, 200, 9000, 90), 0, 0.4)
place(x, slam(0.95, sub=(180, 38), bright=0.9), 0.89, 1.1)
save('se_st_bassroll', gap(x, 0.85, 0.04), 0.95, 2.4)

# リブートゲート突入: プチュン → 0.35秒の無音 → 炎がふき上がる → 一撃 ＋ 合唱（G マイナー）
x = z(4.2)
place(x, puchun(), 0, 1.0)
whoosh = riser(0.55, 150, 5000, 100) + lpf(noise(0.55, 101), 900) * np.linspace(0, 1, int(SR * 0.55)) ** 2
place(x, whoosh, 0.42, 0.7)
place(x, slam(3.2, sub=(170, 36), stab=['G2', 'D3', 'G3', 'Bb3', 'D4']), 1.0, 1.15)
place(x, choir(['G3', 'Bb3', 'D4', 'G4'], 3.0, 2000, 0.04, 1.2), 1.0, 0.6)
place(x, env(lpf(noise(2.5, 102), 1200), 0.05, 0.9), 1.0, 0.35)       # 燃える音
save('se_st_gatein', gap(reverb(x, 1.8, 0.25), 0.96, 0.04), 0.95, 2.6)

# ゲートの印が灯る: ジャキーン ＋ 鐘の和音 ＋ 重低音
x = z(1.6)
metal = sum(np.sin(2 * np.pi * fr * t(1.2)) * a for fr, a in [(1568, 1), (2349, 0.7), (3136, 0.5), (4699, 0.3)])
place(x, env(metal, 0.001, 0.35), 0.03, 0.6); place(x, transient(0.06, 103), 0.03, 0.8)
place(x, sub_hit(190, 50, 0.9, 0.3), 0.03, 1.0)
place(x, sparkle(1.4, 0.06, (1568, 1976, 2349, 3136), 0.06, 0.35), 0)
save('se_st_gatemark', gap(reverb(x, 1.2, 0.2), 0, 0.03), 0.9, 2.0)

# 黒曜モードへ: 低いうなりがふくらむ → 逆再生のシンバル → 間 → 暗い和音（D・E♭・A）の一撃 ＋ うなり声 ＋ 心臓の音2つ
x = z(4.6)
dr = t(1.4); drone = (np.sin(2 * np.pi * 36.7 * dr) + 0.5 * np.sin(2 * np.pi * 55 * dr)) * (dr / 1.4) ** 2
place(x, np.tanh(drone * 2), 0, 0.7); place(x, reverse_swell(1.2, 110), 0.2, 0.7)
place(x, slam(3.0, sub=(140, 32), stab=['D2', 'A2', 'D3', 'Eb3', 'A3'], bright=0.7), 1.44, 1.2)
growl = bp(noise(2.0, 111), 180, 700) * (0.6 + 0.4 * np.sin(2 * np.pi * 7 * t(2.0)))
place(x, np.tanh(growl * 3) * np.minimum(1, t(2.0) / 0.1) * np.exp(-t(2.0) / 1.0), 1.44, 0.45)
place(x, choir(['D3', 'Eb3', 'A3', 'D4'], 2.8, 1200, 0.1, 1.2), 1.44, 0.5)
for k, at in enumerate([3.2, 3.5]): place(x, sub_hit(90, 35, 0.4, 0.12), at, 0.8 - k * 0.2)
save('se_st_kokuyo', gap(reverb(x, 2.0, 0.3), 1.4, 0.04), 0.95, 2.6)

# 神域ラッシュへ（参考の動画の並び: ジャッ → 無音 → 低い声 → 無音 → 全部が一気に鳴る）
x = z(5.0)
place(x, env(bp(noise(0.3, 120), 200, 12000), 0.001, 0.25) * (t(0.3) < 0.29), 0, 0.9)
place(x, sub_hit(180, 45, 0.3, 0.1), 0, 0.8)
vo = t(1.0); vf = 95 + 20 * np.sin(2 * np.pi * 0.8 * vo)
voice = sum(np.sin(2 * np.pi * np.cumsum(vf * h) / SR) / h for h in range(1, 14))
voice = bp(voice, 250, 900) * 1.4 + bp(voice, 1100, 2400) * 0.5
place(x, voice * np.minimum(1, vo / 0.05) * np.minimum(1, (1.0 - vo) / 0.15), 0.6, 0.6)
place(x, slam(3.0, sub=(190, 34), stab=['F2', 'C3', 'Eb3', 'F3', 'C4']), 2.2, 1.25)
place(x, choir(['F3', 'C4', 'Eb4', 'F4'], 2.6, 2400, 0.03, 1.0), 2.2, 0.6)
place(x, zap(11000, 700, 0.5, 0.2), 2.24, 0.5)
place(x, sparkle(2.2, 0.1, (1397, 1760, 2093, 2794, 3520, 4186), 0.05, 0.25), 2.2)
save('se_st_kamiin', gap(reverb(x, 1.8, 0.25), 2.14, 0.06), 0.95, 2.8)

# 神域ラッシュのカウント（3・2・1）: 逆再生のシンバル → 間 → 重低音 ＋ 金属の打音
x = z(1.6)
place(x, reverse_swell(0.45, 121), 0, 0.6)
place(x, sub_hit(200, 40, 1.1, 0.4, 2.8), 0.5, 1.2); place(x, transient(0.08, 122), 0.5, 0.9)
metal = sum(np.sin(2 * np.pi * fr * t(0.9)) * a for fr, a in [(700, 1), (1050, 0.6), (1650, 0.4)])
place(x, env(metal, 0.001, 0.25), 0.5, 0.4)
save('se_st_kamicount', gap(reverb(x, 1.2, 0.2), 0.46, 0.04), 0.95, 2.4)

# 神域ラッシュの当たり（ブラックアウト）: プチュン → 0.75秒の無音 → キュインと一撃 → 合唱ときらきら
x = z(3.8)
place(x, puchun(), 0, 1.0)
k1 = t(0.25); fk = 900 * (5000 / 900) ** (k1 / 0.25)
place(x, np.sin(2 * np.pi * np.cumsum(fk) / SR) * np.minimum(1, k1 / 0.01), 0.85, 0.5)
place(x, slam(2.8, sub=(200, 36), stab=['D3', 'A3', 'D4', 'F#4', 'A4']), 1.1, 1.25)
place(x, choir(['D4', 'F#4', 'A4', 'D5'], 2.6, 2600, 0.03, 1.0), 1.1, 0.5)
place(x, sparkle(2.4, 0.1, (1175, 1480, 1760, 2349, 2960, 3520, 4699, 5920), 0.045, 0.3), 1.1)
save('se_st_kamiwin', gap(reverb(x, 1.8, 0.22), 1.06, 0.04), 0.95, 2.8)
print('done')
