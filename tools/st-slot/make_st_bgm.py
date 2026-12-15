# ST機のBGM（オリジナル曲）を作る。すべて合成（楽器の音もプログラムで作る）。
# 参考にした動画の音を分析した結果（テンポ約144〜152、中心の音は D、E♭ がよく混ざる）に合わせてある。メロディはオリジナル。
#
#   python3 make_st_bgm.py <出力フォルダ>
#   → bgm_st_normal.mp3（ST中） / bgm_st_battle.mp3（バトル） / bgm_st_bonus.mp3（ボーナス）
#     bgm_st_overkill.mp3（上乗せ特化ゾーン） / bgm_st_freeze.mp3（フリーズ。ループしない）
#     bgm_st_gate.mp3（リブートゲート） / bgm_st_kokuyo.mp3（黒曜モード＝上位ST） / bgm_st_shiniki.mp3（神域ラッシュ）
#   ループする曲は、最後のリバーブの残りを頭に重ねてあるので、つなぎ目で途切れない。
import numpy as np, subprocess, os, sys, wave
from scipy import signal

SR = 44100
OUT = sys.argv[1] if len(sys.argv) > 1 else '.'
rng = np.random.default_rng(1)

# ---------------------------------------------------------------------------
# 基本の道具
# ---------------------------------------------------------------------------
def midi(n): return 440.0 * 2 ** ((n - 69) / 12)
NOTE = {'C': 0, 'C#': 1, 'Db': 1, 'D': 2, 'D#': 3, 'Eb': 3, 'E': 4, 'F': 5, 'F#': 6, 'Gb': 6, 'G': 7, 'G#': 8, 'Ab': 8, 'A': 9, 'A#': 10, 'Bb': 10, 'B': 11}
def nm(s):  # 'D3' → 50
    k = s[:-1]; o = int(s[-1]); return 12 * (o + 1) + NOTE[k]
def sos(kind, f, order=2, q=None):
    if kind == 'bp': return signal.butter(order, f, 'bandpass', fs=SR, output='sos')
    return signal.butter(order, f, kind, fs=SR, output='sos')
def filt(x, kind, f, order=2): return signal.sosfilt(sos(kind, f, order), x)
def env_adsr(n, a=0.005, d=0.1, s=0.7, r=0.08):
    na, nd, nr = int(a * SR), int(d * SR), int(r * SR)
    e = np.full(n, s, dtype=float)
    if na: e[:min(na, n)] = np.linspace(0, 1, na)[:min(na, n)]
    if nd and na < n: seg = min(nd, n - na); e[na:na + seg] = np.linspace(1, s, nd)[:seg]
    if nr: e[max(0, n - nr):] *= np.linspace(1, 0, min(nr, n))
    return e
def saw(f, n, ph=0.0):
    t = np.arange(n) / SR; return 2 * ((t * f + ph) % 1.0) - 1
def sq(f, n, pw=0.5): t = np.arange(n) / SR; return np.where((t * f) % 1.0 < pw, 1.0, -1.0)
def sine(f, n, ph=0.0): t = np.arange(n) / SR; return np.sin(2 * np.pi * f * t + ph)
def noise(n): return rng.uniform(-1, 1, n)

class Track:
    """ステレオのミックス先。add(音, 開始秒, 音量, パン -1〜1)"""
    def __init__(self, seconds):
        self.n = int(seconds * SR) + SR * 4
        self.L = np.zeros(self.n); self.R = np.zeros(self.n)
    def add(self, x, t, gain=1.0, pan=0.0):
        i = int(t * SR); j = min(self.n, i + len(x))
        if j <= i: return
        gl = gain * np.cos((pan + 1) * np.pi / 4); gr = gain * np.sin((pan + 1) * np.pi / 4)
        self.L[i:j] += x[:j - i] * gl; self.R[i:j] += x[:j - i] * gr

# 簡単なリバーブ（指数で減る雑音を、左右で別々にたたみこむ）
def reverb_ir(sec, seed):
    r = np.random.default_rng(seed); n = int(sec * SR)
    ir = r.normal(0, 1, n) * np.exp(-np.arange(n) / SR * 6.9 / sec)
    ir = filt(ir, 'lowpass', 6000); ir[:int(0.012 * SR)] = 0
    return ir / np.sqrt(np.sum(ir ** 2))
IR_L, IR_R = reverb_ir(1.8, 3), reverb_ir(1.8, 4)
def reverb(L, R, wet):
    return L + signal.fftconvolve(L, IR_L)[:len(L)] * wet, R + signal.fftconvolve(R, IR_R)[:len(R)] * wet

# ---------------------------------------------------------------------------
# 楽器
# ---------------------------------------------------------------------------
def kick(power=1.0):
    n = int(0.45 * SR); t = np.arange(n) / SR
    f = 52 + 120 * np.exp(-t * 34)
    body = np.sin(2 * np.pi * np.cumsum(f) / SR) * np.exp(-t * 10)
    click = filt(noise(n), 'highpass', 2500) * np.exp(-t * 300) * 0.5
    return np.tanh((body + click) * 1.6 * power)
def snare():
    n = int(0.35 * SR); t = np.arange(n) / SR
    tone = (np.sin(2 * np.pi * 190 * t) + 0.5 * np.sin(2 * np.pi * 330 * t)) * np.exp(-t * 22)
    nz = filt(noise(n), 'bandpass', [1200, 9000]) * np.exp(-t * 13)
    return np.tanh((tone * 0.7 + nz * 1.1) * 1.5)
def clap():
    n = int(0.3 * SR); t = np.arange(n) / SR; nz = filt(noise(n), 'bandpass', [900, 6000])
    e = np.zeros(n)
    for k, d in enumerate([0, 0.011, 0.022]): i = int(d * SR); e[i:] += np.exp(-(t[:n - i]) * (60 if k < 2 else 14))
    return nz * e
def hat(open_=False):
    n = int((0.3 if open_ else 0.06) * SR); t = np.arange(n) / SR
    return filt(noise(n), 'highpass', 7500, 4) * np.exp(-t * (9 if open_ else 70))
def crash():
    n = int(2.2 * SR); t = np.arange(n) / SR
    x = filt(noise(n), 'highpass', 4000, 2) * np.exp(-t * 1.8)
    ring = sum(np.sin(2 * np.pi * f * t) for f in [3300, 4720, 6150]) * 0.05 * np.exp(-t * 2.5)
    return x + ring
def tom(f0):
    n = int(0.4 * SR); t = np.arange(n) / SR; f = f0 * (1 + 0.6 * np.exp(-t * 30))
    return np.sin(2 * np.pi * np.cumsum(f) / SR) * np.exp(-t * 9)

# 歪んだギター（パワーコード）。mute=True でブリッジミュートの短い刻み
def guitar(notes, dur, mute=False, drive=7.0):
    n = int(dur * SR)
    x = np.zeros(n)
    for m in notes:
        f = midi(m)
        for det, ph in ((-0.12, 0.0), (0.12, 0.37)):
            x += saw(f * 2 ** (det / 12 / 10), n, ph)
    x /= len(notes) * 2
    e = env_adsr(n, 0.002, 0.08 if mute else 0.3, 0.25 if mute else 0.8, 0.03 if mute else 0.06)
    if mute: e *= np.exp(-np.arange(n) / SR * 9)
    x = np.tanh(filt(x, 'highpass', 130) * drive * e)
    x = filt(x, 'lowpass', 3600 if mute else 5600, 4)         # キャビネットのこもり
    x += filt(x, 'bandpass', [600, 1400]) * 0.4               # 中域の張り
    return x * 0.6
def bass(m, dur, drive=2.5):
    n = int(dur * SR); f = midi(m)
    x = saw(f, n) * 0.6 + sine(f, n) * 0.8 + sq(f, n) * 0.2
    x = np.tanh(x * drive) * env_adsr(n, 0.003, 0.1, 0.8, 0.03)
    return filt(x, 'lowpass', 900, 4)
def supersaw(m, dur, cut=5000, a=0.01, r=0.12, voices=7, spread=0.25):
    n = int(dur * SR); f = midi(m); x = np.zeros(n)
    for v in range(voices):
        d = (v - (voices - 1) / 2) / ((voices - 1) / 2) * spread
        x += saw(f * 2 ** (d / 12), n, rng.uniform())
    x /= voices
    return filt(x, 'lowpass', cut, 2) * env_adsr(n, a, 0.15, 0.85, r)
def pluck(m, dur):   # アルペジオ用の、はじく音
    n = int(dur * SR); f = midi(m); t = np.arange(n) / SR
    x = (saw(f, n) * 0.6 + sq(f * 2, n, 0.3) * 0.25)
    cut = 600 + 5200 * np.exp(-t * 14)
    # 時間で変わるローパス（区間ごとに）
    y = np.zeros(n); blk = 512
    zi = None
    for i in range(0, n, blk):
        s2 = sos('lowpass', min(15000, cut[i]), 2)
        seg = x[i:i + blk]
        if zi is None: zi = signal.sosfilt_zi(s2) * 0
        y[i:i + blk], zi = signal.sosfilt(s2, seg, zi=zi)
    return y * np.exp(-t * 6)
def pad(ms, dur, bright=1600):   # 合唱のような、厚いパッド
    n = int(dur * SR); x = np.zeros(n); t = np.arange(n) / SR
    vib = 1 + 0.004 * np.sin(2 * np.pi * 5.2 * t)
    for m in ms:
        f = midi(m)
        for d in (-0.08, 0, 0.08):
            x += 2 * ((np.cumsum(f * 2 ** (d / 12) * vib) / SR + rng.uniform()) % 1.0) - 1
    x /= len(ms) * 3
    x = filt(x, 'lowpass', bright, 2)
    # 「あー」の声に近づける（フォルマント）
    x = filt(x, 'bandpass', [500, 900]) * 1.2 + filt(x, 'bandpass', [1000, 1400]) * 0.7 + x * 0.3
    return x * env_adsr(n, 0.25, 0.2, 0.9, 0.4)
def strings_stac(m, dur):
    n = int(dur * SR); f = midi(m)
    x = saw(f, n) * 0.5 + saw(f * 1.003, n, 0.3) * 0.5
    return filt(x, 'lowpass', 3500, 2) * env_adsr(n, 0.004, 0.08, 0.3, 0.05)
def bell(m, dur):
    n = int(dur * SR); t = np.arange(n) / SR; f = midi(m)
    x = sum(a * np.sin(2 * np.pi * f * r * t) * np.exp(-t * dcy) for r, a, dcy in [(1, 1, 3), (2.76, 0.5, 5), (5.4, 0.25, 8), (8.9, 0.12, 12)])
    return x
def sub_pulse(m, dur):   # 重低音の連打の1発（音程が上から落ちる低い打音）
    n = int(dur * SR); t = np.arange(n) / SR; f = midi(m) + (250 - midi(m)) * np.exp(-t * 40)
    x = np.sin(2 * np.pi * np.cumsum(f) / SR) + 0.3 * np.sin(4 * np.pi * np.cumsum(f) / SR)
    return np.tanh(x * 2.2) * np.exp(-t * 9) * np.minimum(1, (dur - t) / 0.01)
def riser(dur, up=True):
    n = int(dur * SR); t = np.arange(n) / SR
    x = filt(noise(n), 'bandpass', [300, 9000]) * (t / dur) ** 2
    f = 200 + 2400 * (t / dur) ** 2 if up else 2400 - 2200 * (t / dur)
    return x * 0.6 + np.sin(2 * np.pi * np.cumsum(f) / SR) * 0.15 * (t / dur)

# ---------------------------------------------------------------------------
# 曲を組み立てる
#   chords: 1小節ごとの [ルート, 種類]。種類 'm'=短三和音 'M'=長三和音 '5'=パワーコード
# ---------------------------------------------------------------------------
def triad(root, kind):
    if kind == 'm': return [root, root + 3, root + 7]
    if kind == 'M': return [root, root + 4, root + 7]
    if kind == 'sus': return [root, root + 5, root + 7]
    return [root, root + 7, root + 12]

def build(name, bpm, bars, chords, style, melody=None, master=1.0, loop=True, wet=0.22):
    beat = 60 / bpm; bar = beat * 4; s16 = beat / 4
    T = Track(bars * bar)
    for b in range(bars):
        root, kind = chords[b % len(chords)]
        t0 = b * bar
        sec = (b // 8) % 4   # 8小節ごとの区切り
        # ---- ドラム ----
        if b % 8 == 0: T.add(crash(), t0, 0.35, 0.3)
        for st in range(16):
            tt = t0 + st * s16
            K = style['kick'](b, st); S = style['snare'](b, st); Hh = style['hat'](b, st)
            if K: T.add(kick(), tt, 0.5 * K)
            if S: T.add(snare(), tt, 0.62 * S, 0.05)
            if Hh == 1: T.add(hat(), tt, 0.3 * (1.2 if st % 4 == 0 else 0.8), -0.3)
            if Hh == 2: T.add(hat(True), tt, 0.26, -0.3)
        if b % 8 == 7 and style.get('fill', True):   # 8小節目の終わりはタムのフィル
            for k, f0 in enumerate([180, 150, 120, 95]):
                T.add(tom(f0), t0 + bar - beat + k * s16, 0.5, 0.4 - k * 0.25)
                T.add(snare(), t0 + bar - beat + k * s16, 0.2)
        # ---- ギター・ベース ----
        gnotes = [root - 12, root - 5, root]   # パワーコード（低め）
        for st in range(16):
            g = style['gtr'](b, st)
            tt = t0 + st * s16
            if g == 1:
                x = guitar(gnotes, s16 * 1.05, mute=True); T.add(x, tt, 0.7, -0.6); T.add(x, tt + 0.012, 0.7, 0.6)
            elif g == 2:
                x = guitar(gnotes + [root + 7] if kind != '5' else gnotes, beat * 2 - 0.02); T.add(x, tt, 0.65, -0.65); T.add(x, tt + 0.015, 0.65, 0.65)
            bs = style['bass'](b, st)
            if bs: T.add(bass(root - 12 + (12 if bs == 2 else 0), s16 * (1.6 if bs else 1)), tt, 0.32)
        # ---- 上ものの和音 ----
        if style.get('pad'):
            T.add(pad([m + 12 for m in triad(root, kind if kind != '5' else 'm')], bar + 0.02, style.get('padBright', 1600)), t0, style['pad'], 0)
        if style.get('saw'):
            for st in range(16):
                if style['saw'](b, st):
                    for m in triad(root, kind if kind != '5' else 'm'): T.add(supersaw(m + 12, s16 * 1.6, 3800, 0.003, 0.05), t0 + st * s16, style.get('sawGain', 0.11) / 3, 0)
        if style.get('arp'):
            seq = style['arp'](root, kind)
            for st in range(16):
                m = seq[st % len(seq)]
                T.add(pluck(m, s16 * 1.8), t0 + st * s16, style.get('arpGain', 0.1), 0.35 if st % 2 else -0.35)
        if style.get('strings'):
            seq = style['strings'](root, kind)
            for st in range(16):
                if seq[st] is not None: T.add(strings_stac(seq[st], s16 * 0.9), t0 + st * s16, 0.16, 0.25)
        if style.get('pulse'):   # 重低音の連打（16分）
            for st in range(16):
                pg = style['pulse'](b, st)
                if pg: T.add(sub_pulse(root - 24, s16 * 0.95), t0 + st * s16, 0.34 * pg)
        if style.get('choir'):
            T.add(pad([m + style.get('choirOct', 12) for m in triad(root, kind if kind != '5' else 'm')] + [root + style.get('choirOct', 12) + 12], bar + 0.02, style.get('choirBright', 2000)), t0, style['choir'], 0)
        if style.get('riser') and b % 8 == 7: T.add(riser(bar), t0, style['riser'])
        # のばしたままの低いベース（参考の曲は、低い音がずっと鳴っている）
        if style.get('sub'):
            n_ = int(bar * SR); sub = sine(midi(root - 12), n_) * env_adsr(n_, 0.02, 0.1, 0.9, 0.05)
            T.add(np.tanh(sub * 1.5), t0, style['sub'])
    # ---- メロディ（[小節, 16分の位置, 長さ(16分), 音] の並び） ----
    if melody:
        for (b, st, ln, m, *opt) in melody:
            if b >= bars: continue
            inst = opt[0] if opt else 'lead'
            dur = ln * s16
            if inst == 'lead':
                x = supersaw(m, dur, 8000, 0.008, 0.1, 5, 0.12) + supersaw(m + 12, dur, 7000, 0.008, 0.1, 3, 0.08) * 0.45
                T.add(x, b * bar + st * s16, style.get('leadGain', 0.2) * 1.6, 0.1)
            elif inst == 'bell':
                T.add(bell(m, dur + 0.6), b * bar + st * s16, 0.16, -0.2)
    L, R = T.L, T.R
    L, R = reverb(L, R, wet)
    total = int(bars * bar * SR)
    if loop:
        # 曲の終わりを越えた残り（リバーブなど）を、頭に重ねて、つなぎ目をなくす
        tailL, tailR = L[total:], R[total:]
        L, R = L[:total].copy(), R[:total].copy()
        k = min(len(tailL), total); L[:k] += tailL[:k]; R[:k] += tailR[:k]
    else:
        L, R = L[:total + SR * 2], R[:total + SR * 2]
    return master_out(name, L, R, master)

def master_out(name, L, R, master):
    # 低域を締めて、軽いコンプ → やわらかいクリップ → -1dB にそろえる
    L = filt(L, 'highpass', 30); R = filt(R, 'highpass', 30)
    # 高い音を少し持ち上げる（きらびやかさ）、低すぎる音を少し下げる
    L = L + filt(L, 'highpass', 3000) * 0.9 - filt(L, 'lowpass', 90) * 0.35
    R = R + filt(R, 'highpass', 3000) * 0.9 - filt(R, 'lowpass', 90) * 0.35
    peak = max(np.max(np.abs(L)), np.max(np.abs(R))) + 1e-9
    L /= peak; R /= peak
    L = np.tanh(L * 1.8 * master) / np.tanh(1.8 * master); R = np.tanh(R * 1.8 * master) / np.tanh(1.8 * master)
    g = 10 ** (-1 / 20) / max(np.max(np.abs(L)), np.max(np.abs(R)))
    st = (np.stack([L, R], 1) * g * 32767).astype(np.int16)
    wav = os.path.join(OUT, name + '.wav')
    with wave.open(wav, 'wb') as w:
        w.setnchannels(2); w.setsampwidth(2); w.setframerate(SR); w.writeframes(st.tobytes())
    mp3 = os.path.join(OUT, name + '.mp3')
    subprocess.run(['ffmpeg', '-v', 'error', '-y', '-i', wav, '-codec:a', 'libmp3lame', '-b:a', '160k', mp3], check=True)
    os.remove(wav)
    print(name, round(len(L) / SR, 1), 's')

# ---------------------------------------------------------------------------
# 各曲
# ---------------------------------------------------------------------------
D, Eb, F, G, A, Bb, C = nm('D4'), nm('Eb4'), nm('F4'), nm('G4'), nm('A4'), nm('Bb4'), nm('C4')

def mel(lines):
    out = []
    for b0, notes in lines:
        st = 0; b = b0
        for tok in notes.split():
            if tok == '|':
                if st > 0: b += 1; st = 0
                continue
            n_, ln = tok.split(':'); ln = int(ln)
            if n_ != 'r': out.append((b, st, ln, nm(n_)))
            st += ln
            while st >= 16: st -= 16; b += 1
    return out

# ===== ST中（148 BPM、D マイナー。走る感じのロック） =====
def st_style():
    return {
        'kick': lambda b, s: 1 if s in (0, 6, 8, 10) or (b % 2 and s == 14) else 0,
        'snare': lambda b, s: 1 if s in (4, 12) else 0,
        'hat': lambda b, s: (2 if s == 14 and b % 4 == 3 else 1) if s % 2 == 0 else 0,
        'gtr': lambda b, s: (2 if s == 0 and b % 2 == 0 and (b // 8) % 2 == 1 else (1 if s % 2 == 0 and not ((b // 8) % 2 == 1 and s < 8 and b % 2 == 0) else 0)),
        'bass': lambda b, s: 1 if s % 2 == 0 else 0,
        'arp': lambda r, k: [m + 12 for m in [r, r + 7, r + 12, r + (3 if k != 'M' else 4) + 12, r + 7, r + 12, r + 15, r + 12]],
        'arpGain': 0.07, 'pad': 0.12, 'leadGain': 0.17, 'riser': 0.25,
    }
st_chords = [(nm('D3'), 'm'), (nm('D3'), 'm'), (nm('Bb2'), 'M'), (nm('C3'), 'M'), (nm('D3'), 'm'), (nm('D3'), 'm'), (nm('Eb3'), 'M'), (nm('C3'), 'M')]
st_mel = mel([
    (8,  'D5:4 F5:2 G5:2 A5:6 G5:2 | F5:4 E5:4 D5:4 C5:4 | D5:6 F5:2 A5:4 Bb5:4 | A5:12 r:4 |'
         ' D5:4 F5:2 G5:2 A5:6 C6:2 | Bb5:4 A5:4 G5:4 F5:4 | Eb5:6 F5:2 G5:4 Bb5:4 | A5:16'),
    (24, 'A5:2 D6:2 A5:2 G5:2 F5:4 D5:4 | Bb5:6 A5:2 G5:8 | A5:2 C6:2 A5:2 G5:2 F5:4 E5:4 | D5:16 |'
         ' F5:4 G5:4 A5:4 C6:4 | D6:6 C6:2 Bb5:8 | A5:4 G5:4 Eb5:4 F5:4 | D5:16'),
])

# ===== バトル（158 BPM、D の暗い響き。16分のギャロップ） =====
def battle_style():
    gallop = (0, 2, 3, 4, 6, 7, 8, 10, 11, 12, 14, 15)
    return {
        'kick': lambda b, s: 1 if (s in gallop and (b // 4) % 2 == 1) or s in (0, 3, 6, 8, 11, 14) else 0,
        'snare': lambda b, s: 1 if s in (4, 12) else (0.5 if b % 4 == 3 and s in (13, 15) else 0),
        'hat': lambda b, s: 1 if s % 2 == 0 else 0,
        'gtr': lambda b, s: 1 if s in gallop else 0,
        'bass': lambda b, s: 1 if s in gallop else 0,
        'strings': lambda r, k: [r + 12, None, r + 13, None, r + 16, None, r + 13, None, r + 12, None, r + 13, r + 16, r + 19, None, r + 18, None],
        'pad': 0.16, 'padBright': 1300, 'leadGain': 0.16, 'riser': 0.3, 'sub': 0.2,
    }
battle_chords = [(nm('D3'), '5'), (nm('D3'), '5'), (nm('Eb3'), '5'), (nm('D3'), '5'), (nm('C3'), '5'), (nm('Bb2'), '5'), (nm('Eb3'), '5'), (nm('A2'), '5')]
battle_mel = mel([
    (8,  'D5:8 Eb5:8 | F#5:6 G5:2 A5:8 | Bb5:4 A5:4 G5:4 F#5:4 | Eb5:8 D5:8 |'
         ' D5:4 F#5:4 A5:4 D6:4 | C6:6 Bb5:2 A5:8 | G5:4 Bb5:4 Eb6:8 | C#6:8 A5:8'),
])

# ===== ボーナス（150 BPM、D メジャー。勝ちの明るさ） =====
def bonus_style():
    return {
        'kick': lambda b, s: 1 if s % 4 == 0 else 0,
        'snare': lambda b, s: 1 if s in (4, 12) else 0,
        'hat': lambda b, s: 2 if s % 4 == 2 else 0,
        'gtr': lambda b, s: 2 if s in (0, 8) else 0,
        'bass': lambda b, s: (2 if s % 4 == 2 else 1) if s % 2 == 0 else 0,
        'saw': lambda b, s: s in (2, 6, 10, 14),
        'sawGain': 0.12,
        'arp': lambda r, k: [m + 12 for m in [r, r + 4, r + 7, r + 12, r + 16, r + 12, r + 7, r + 4]],
        'arpGain': 0.06, 'pad': 0.1, 'leadGain': 0.2, 'riser': 0.3,
    }
bonus_chords = [(nm('D3'), 'M'), (nm('A2'), 'M'), (nm('B2'), 'm'), (nm('G2'), 'M'), (nm('D3'), 'M'), (nm('A2'), 'M'), (nm('G2'), 'M'), (nm('A2'), 'M')]
bonus_mel = mel([
    (0,  'F#5:4 A5:4 D6:6 C#6:2 | B5:4 A5:4 F#5:4 E5:4 | D5:4 F#5:4 B5:6 A5:2 | G5:8 A5:8 |'
         ' F#5:4 A5:4 D6:6 E6:2 | F#6:4 E6:4 C#6:4 A5:4 | B5:4 D6:4 G6:4 F#6:4 | E6:16'),
    (8,  'D6:2 C#6:2 B5:2 A5:2 F#5:4 A5:4 | E6:6 D6:2 C#6:8 | B5:2 A5:2 F#5:2 D5:2 B5:4 D6:4 | G5:4 B5:4 D6:8 |'
         ' A5:4 D6:4 F#6:6 E6:2 | D6:4 C#6:4 A5:8 | B5:4 G5:4 D6:4 B5:4 | A5:8 C#6:4 E6:4'),
])

# ===== オーバーキルの上乗せ特化ゾーン（152 BPM、G マイナー → D。四つ打ち＋16分のベース。いちばん大きく） =====
def ok_style():
    return {
        'kick': lambda b, s: 1 if s % 4 == 0 else 0,
        'snare': lambda b, s: 1 if s in (4, 12) else (0.6 if b % 2 == 1 and s == 14 else 0),
        'hat': lambda b, s: 2 if s % 4 == 2 else 1,
        'gtr': lambda b, s: 1 if s % 2 == 0 else 0,
        'bass': lambda b, s: 0 if s % 4 == 0 else 1,
        'saw': lambda b, s: s % 4 == 2,
        'sawGain': 0.16,
        'arp': lambda r, k: [m + 12 for m in [r, r + 12, r + 7, r + 12, r + (3 if k == 'm' else 4) + 12, r + 12, r + 7, r + 19]],
        'arpGain': 0.07, 'pad': 0.09, 'leadGain': 0.22, 'riser': 0.35, 'fill': False, 'sub': 0.28,
    }
ok_chords = [(nm('G2'), 'm'), (nm('Eb3'), 'M'), (nm('F3'), 'M'), (nm('D3'), 'M'), (nm('G2'), 'm'), (nm('Eb3'), 'M'), (nm('F3'), 'M'), (nm('D3'), 'M')]
ok_mel = mel([
    (0,  'G5:4 Bb5:4 D6:4 G6:4 | G6:6 F6:2 Eb6:8 | F6:4 Eb6:4 D6:4 C6:4 | D6:8 F#6:8 |'
         ' G6:4 F6:4 D6:4 Bb5:4 | C6:6 D6:2 Eb6:8 | D6:4 C6:4 A5:4 F5:4 | F#5:8 A5:8'),
    (8,  'Bb5:2 D6:2 G6:4 F6:2 D6:2 Bb5:4 | G6:6 Bb6:2 G6:8 | A6:2 F6:2 C6:4 A5:2 C6:2 F6:4 | F#6:16 |'
         ' G6:4 D6:4 Bb5:4 G5:4 | Eb6:4 G6:4 Bb6:8 | A6:4 F6:4 C6:4 F6:4 | F#6:8 D6:8'),
])

# ===== フリーズ（ループしない。低いうなりと心臓の音が、だんだん速く大きく） =====
def freeze_track():
    dur = 9.0; T = Track(dur)
    n = int(dur * SR); t = np.arange(n) / SR
    drone = (sine(midi(nm('D1')), n) * 0.8 + saw(midi(nm('D2')), n) * 0.15 + saw(midi(nm('A1')), n) * 0.12)
    drone = filt(drone, 'lowpass', 300) * np.minimum(1, t / 2.0) * (0.6 + 0.4 * t / dur)
    T.add(drone, 0, 0.7)
    T.add(pad([nm('D3'), nm('Eb3'), nm('A3')], dur - 1, 900), 1.0, 0.18)
    tt = 1.2; gap = 1.0
    while tt < dur - 1.6:
        T.add(kick(0.8), tt, 0.7); T.add(kick(0.6), tt + 0.18, 0.45)
        tt += gap; gap = max(0.32, gap * 0.86)
    T.add(riser(1.6), dur - 1.8, 0.6)
    T.add(crash(), dur - 0.2, 0.5)
    L, R = reverb(T.L, T.R, 0.35)
    return master_out('bgm_st_freeze', L[:n + SR * 2], R[:n + SR * 2], 0.9)

# ===== リブートゲート（160 BPM、G マイナー。合唱と刻みで、何かが起きそうな緊張） =====
def gate_style():
    return {
        'kick': lambda b, s: 1 if s in (0, 4, 8, 12) or (b % 2 and s in (14, 15)) else 0,
        'snare': lambda b, s: 1 if s in (4, 12) else 0,
        'hat': lambda b, s: 1 if s % 2 == 0 else 0,
        'gtr': lambda b, s: 1 if s % 2 == 0 else 0,
        'bass': lambda b, s: 1 if s % 2 == 0 else 0,
        'arp': lambda r, k: [m + 12 for m in [r, r + 7, r + 12, r + 15, r + 19, r + 15, r + 12, r + 7]],
        'arpGain': 0.08, 'choir': 0.2, 'choirBright': 2200, 'leadGain': 0.18, 'riser': 0.35, 'sub': 0.18,
    }
gate_chords = [(nm('G2'), 'm'), (nm('Eb3'), 'M'), (nm('F3'), 'M'), (nm('D3'), 'M'), (nm('G2'), 'm'), (nm('Eb3'), 'M'), (nm('C3'), 'm'), (nm('D3'), 'M')]
gate_mel = mel([
    (8, 'G5:6 A5:2 Bb5:4 D6:4 | Eb6:8 D6:4 C6:4 | F6:6 Eb6:2 D6:4 C6:4 | F#5:16 |'
        ' G5:4 Bb5:4 D6:4 G6:4 | G6:6 F6:2 Eb6:8 | Eb6:4 D6:4 C6:4 Bb5:4 | A5:8 F#5:8'),
])

# ===== 黒曜モード（上位ST。140 BPM、D の暗い響き（D・E♭・A）。半分のテンポのような重い刻み、低い合唱、冷たい鐘） =====
def kokuyo_style():
    chug = (0, 3, 6, 8, 10, 11, 14)
    return {
        'kick': lambda b, s: 1 if s in (0, 3, 6, 10) or (b % 4 == 3 and s in (12, 13, 14, 15)) else 0,
        'snare': lambda b, s: 1 if s == 8 else 0,
        'hat': lambda b, s: (2 if s == 4 else 1) if s % 2 == 0 else 0,
        'gtr': lambda b, s: (2 if s == 0 and b % 4 == 0 else 1) if s in chug else 0,
        'bass': lambda b, s: 1 if s in chug else 0,
        'pad': 0.0, 'choir': 0.24, 'choirOct': 0, 'choirBright': 1100, 'leadGain': 0.14, 'riser': 0.25, 'sub': 0.3, 'fill': False,
    }
kokuyo_chords = [(nm('D3'), 'm'), (nm('D3'), 'm'), (nm('Eb3'), 'M'), (nm('D3'), 'm'), (nm('Bb2'), 'M'), (nm('A2'), 'm'), (nm('Eb3'), 'M'), (nm('A2'), '5')]
kokuyo_mel = mel([
    (0, 'D6:2 r:2 A5:2 r:2 Eb6:4 D6:4 | r:16 | D6:2 r:2 A5:2 r:2 F6:4 Eb6:4 | r:16 |'
        ' D6:2 r:2 A5:2 r:2 Eb6:4 D6:4 | r:16 | Bb5:2 r:2 A5:2 r:2 Eb5:4 D5:4 | r:16'),
]) 
kokuyo_bell = [(b, st, ln, m, 'bell') for (b, st, ln, m) in kokuyo_mel]
kokuyo_lead = mel([
    (8, 'D5:8 Eb5:8 | F5:6 Eb5:2 D5:8 | A4:8 Bb4:4 A4:4 | D5:16 |'
        ' D5:4 F5:4 A5:8 | Bb5:6 A5:2 Eb5:8 | D5:4 Eb5:4 F5:4 A5:4 | D5:16'),
])

# ===== 神域ラッシュ（152 BPM、D マイナー ＋ E♭。四つ打ち ＋ 16分の重低音の連打 ＋ 合唱。いちばん激しく） =====
def kami_style():
    return {
        'kick': lambda b, s: 1 if s % 4 == 0 else 0,
        'snare': lambda b, s: 1 if s in (4, 12) else (0.6 if b % 2 and s in (13, 15) else 0),
        'hat': lambda b, s: 2 if s % 4 == 2 else 1,
        'gtr': lambda b, s: 1 if s % 2 == 0 else 0,
        'pulse': lambda b, s: 0 if s % 4 == 0 else (1.0 if (b % 4 == 3 and s >= 8) else 0.7),
        'bass': lambda b, s: 0,
        'saw': lambda b, s: s in (0, 3, 6, 10, 12),
        'sawGain': 0.15, 'choir': 0.18, 'choirBright': 2600, 'leadGain': 0.22, 'riser': 0.4, 'fill': False,
    }
kami_chords = [(nm('D3'), 'm'), (nm('Eb3'), 'M'), (nm('C3'), 'm'), (nm('D3'), 'M'), (nm('D3'), 'm'), (nm('Eb3'), 'M'), (nm('F3'), 'M'), (nm('A2'), 'M')]
kami_mel = mel([
    (0, 'D6:4 F6:4 A6:6 G6:2 | Eb6:8 G6:4 Bb6:4 | C6:4 Eb6:4 G6:4 F6:4 | F#6:16 |'
        ' D6:4 F6:4 A6:4 D7:4 | Bb6:6 A6:2 G6:8 | A6:4 F6:4 C6:4 F6:4 | E6:8 C#6:8'),
    (8, 'A6:2 G6:2 F6:2 D6:2 A6:4 D7:4 | Eb7:6 D7:2 Bb6:8 | G6:2 Eb6:2 C6:2 Eb6:2 G6:4 C7:4 | F#6:16 |'
        ' D7:4 A6:4 F6:4 D6:4 | G6:4 Bb6:4 Eb7:8 | F6:4 A6:4 C7:4 F7:4 | E7:8 C#7:8'),
])

if __name__ == '__main__':
    os.makedirs(OUT, exist_ok=True)
    which = sys.argv[2:] or ['normal', 'battle', 'bonus', 'overkill', 'freeze', 'gate', 'kokuyo', 'shiniki']
    if 'normal' in which: build('bgm_st_normal', 148, 32, st_chords, st_style(), st_mel, 1.0)
    if 'battle' in which: build('bgm_st_battle', 158, 16, battle_chords, battle_style(), battle_mel, 1.1)
    if 'bonus' in which: build('bgm_st_bonus', 150, 16, bonus_chords, bonus_style(), bonus_mel, 1.0)
    if 'overkill' in which: build('bgm_st_overkill', 152, 16, ok_chords, ok_style(), ok_mel, 1.25, wet=0.18)
    if 'freeze' in which: freeze_track()
    if 'gate' in which: build('bgm_st_gate', 160, 16, gate_chords, gate_style(), gate_mel, 1.1)
    if 'kokuyo' in which: build('bgm_st_kokuyo', 140, 16, kokuyo_chords, kokuyo_style(), kokuyo_bell + kokuyo_lead, 1.15, wet=0.3)
    if 'shiniki' in which: build('bgm_st_shiniki', 152, 16, kami_chords, kami_style(), kami_mel, 1.3, wet=0.2)
