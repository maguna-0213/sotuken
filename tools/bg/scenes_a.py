# 新しい場所の背景（その1）：公園・定食屋・社員食堂・研修室・サーバ室
from draw import *
from lib import save as save_frames, sheet
import numpy as np, sys

def petals(seed, n, region, drift, cols):
    r = np.random.default_rng(seed); x0, y0, x1, y1 = region
    ps = [(r.uniform(x0, x1), r.uniform(y0, y1), cols[int(r.integers(len(cols)))]) for _ in range(n)]
    def f(img, k):
        for x, y, c in ps:
            xx = int(x + drift[0] * k) % 320; yy = int(y0 + (y - y0 + drift[1] * k) % (y1 - y0))
            img[yy, xx] = hexc(c)
            if xx + 1 < 320: img[yy, xx + 1] = hexc(c)
    return f

def city(s, y_base, cols, seed, hmin=14, hmax=40):
    r = np.random.default_rng(seed); x = -4
    while x < 320:
        w = int(r.integers(18, 34)); h = int(r.integers(hmin, hmax)); c = cols[int(r.integers(len(cols)))]
        s.box(x, y_base - h, x + w, y_base + 4, c)
        for wy in range(y_base - h + 5, y_base - 2, 6):
            for wx in range(x + 4, x + w - 3, 6): s.fill(wx, wy, wx + 3, wy + 2, '#e2e8be')
        x += w + int(r.integers(-2, 3))

def sakura(s, cx, top, scale=1.0):
    s.box(cx - 3, top + int(34 * scale), cx + 3, top + int(80 * scale), '#825a3c', shade=('#6e4632', 2))
    for dx, dy, r in [(-22, 22, 16), (0, 10, 20), (22, 22, 16), (-12, 34, 15), (14, 36, 15), (0, 28, 14)]:
        s.circle(cx + int(dx * scale), top + int(dy * scale), int(r * scale), '#f2b8c8', shade='#de96ac')

# ---- 公園（春の昼休み）----
def park():
    s = Scene(seed=41)
    s.fill(0, 0, 320, 100, '#a4d2ec').dith(0, 0, 320, 30, '#a4d2ec', '#cce4f4', 'checker')
    for (cx, cy, r) in [(60, 22, 9), (72, 18, 11), (84, 23, 8), (250, 30, 8), (260, 26, 10)]: s.circle(cx, cy, r, '#fafaf8', line=False)
    city(s, 92, ['#a0aec0', '#8e9cb0', '#b4bfcc'], 3, 12, 34)
    s.fill(0, 96, 320, 180, '#8cc070').dith(0, 96, 320, 180, '#8cc070', '#7ab05e', 'sparse')
    s.hline(0, 319, 96)
    s.poly([(130, 96), (190, 96), (300, 180), (40, 180)], '#e6d6b4')
    s.dith(0, 0, 0, 0, '#e6d6b4', '#d6c6a4')
    sakura(s, 40, 18, 1.15); sakura(s, 280, 14, 1.25); sakura(s, 160, 40, 0.75)
    # 街灯
    s.box(214, 40, 218, 132, '#4a4e5c').box(206, 34, 226, 42, '#5a5e6c').box(209, 42, 223, 46, '#faf4d2', line=False)
    # ベンチ（お弁当つき）
    s.box(70, 136, 150, 142, '#c8a474', shade=('#ba8c5c', 6)).box(70, 126, 150, 131, '#c8a474')
    for x in (76, 140): s.box(x, 142, x + 4, 158, '#5a5e6c')
    s.box(96, 130, 112, 136, '#c83c3c').box(118, 122, 123, 136, '#b8dcf0')
    s.fn(petals(4, 90, (0, 0, 320, 178), (4, 5), ['#f8d4de', '#f2b8c8', '#e8a0b4']))
    return s

# ---- 定食屋（昼休み）----
def diner():
    s = Scene(seed=42)
    s.fill(0, 0, 320, 180, '#c49c6c')
    s.fill(0, 0, 320, 10, '#967860').hline(0, 319, 10)
    # 壁の板目
    for x in range(0, 320, 16): s.vline(x, 10, 96, '#b08c62', jit=False)
    # メニューの札（文字の代わりに縦線）
    for i, x in enumerate(range(14, 306, 22)):
        s.box(x, 16, x + 16, 48, '#f6f4ee')
        for j in range(3): s.vline(x + 5 + j * 4, 20, 20 + [22, 16, 24, 12, 20][(i + j) % 5], '#402c2c', jit=False)
        s.fill(x + 3, 42, x + 13, 45, ['#c83c3c', '#402c2c'][i % 2])
    # 厨房の入り口とのれん
    s.box(110, 52, 210, 120, '#5a4a3a')
    s.fill(111, 92, 209, 120, '#7a6a5a')
    for i, x in enumerate(range(110, 210, 25)):
        s.box(x, 52, x + 25, 84, '#2e4a7a', shade=('#26406c', 4))
    s.circle(160, 66, 8, '#f6f4ee', line=False).circle(160, 66, 4, '#2e4a7a', line=False)
    # 湯気の出る、ごはんの釜
    s.box(130, 98, 150, 114, '#78787e').box(170, 102, 192, 114, '#a4a6ac')
    s.fn(lambda img, k: [img.__setitem__((y, 140 + ((y + k) // 3) % 3), hexc('#f6f4ee')) for y in range(86, 96, 2)])
    # カウンター
    s.box(-2, 112, 322, 124, '#e6c896', shade=('#cca874', 0)).box(-2, 124, 322, 150, '#a68256', shade=('#967860', 12))
    s.dith(0, 125, 320, 150, '#a68256', '#967860', 'diag')
    # カウンターの上：定食・湯のみ・しょうゆ
    s.box(40, 104, 80, 112, '#402c2c').box(44, 100, 56, 106, '#f6f4ee').box(60, 101, 74, 107, '#e69646')
    s.box(240, 102, 248, 112, '#7c8ea4').box(262, 98, 268, 112, '#402c2c').box(276, 103, 284, 112, '#c83c3c')
    # いす
    for x in range(20, 320, 60): s.box(x, 150, x + 34, 158, '#c83c3c').box(x + 14, 158, x + 20, 180, '#5a5e6c')
    # 上の明かり
    for x in (60, 260): s.box(x - 8, 0, x + 8, 8, '#f6dca0').fill(x - 6, 8, x + 6, 10, '#fae6b4')
    return s

# ---- 社員食堂（昼休み）----
def cafeteria():
    s = Scene(seed=43)
    s.fill(0, 0, 320, 100, '#eee8d6').fill(0, 0, 320, 12, '#e4d6ac').hline(0, 319, 12)
    # 大きな窓
    s.box(8, 18, 200, 84, '#9ccce8')
    city(s, 80, ['#8e9cb0', '#7c8ea4', '#a0aec0'], 9, 10, 30)
    # 窓の外にはみ出したビルを、壁の色で消す
    s.fill(0, 13, 8, 100, '#eee8d6').fill(201, 13, 320, 100, '#eee8d6').fill(0, 85, 320, 100, '#eee8d6')
    for x in (72, 136): s.vline(x, 18, 84)
    s.box(8, 18, 200, 84, None)
    s.fill(9, 82, 200, 84, '#9ccce8')
    # 今日のメニューの黒板
    s.box(214, 20, 306, 70, '#2e4a3e', shade=('#26403a', 4))
    for i, y in enumerate(range(28, 66, 8)): s.hline(222, 222 + [60, 48, 66, 40, 54][i], y, '#e8ecf0', jit=False)
    s.fill(286, 26, 298, 30, '#fae66e')
    # 床
    s.fill(0, 100, 320, 180, '#d6d2c8').dith(0, 100, 320, 180, '#d6d2c8', '#c2beb4', 'diag').hline(0, 319, 100)
    # 配ぜんのカウンター（右）
    s.box(212, 76, 322, 104, '#b2b6ba', shade=('#969aa0', 8))
    for x in (222, 248, 274): s.box(x, 70, x + 18, 77, '#f6f4ee')
    # コーヒーマシン（同期のコーヒーは、ここでも入れられる）
    s.box(296, 50, 316, 77, '#343842', shade=('#2a2e38', 3)).box(300, 64, 312, 76, '#4a4e5c').box(302, 69, 310, 76, '#9ccce8')
    s.fill(299, 54, 302, 57, '#cc4640').fill(305, 54, 308, 57, '#5ad278')
    s.fn(lambda img, k: [img.__setitem__((y, 231 + ((y + k) // 3) % 3), hexc('#ffffff')) for y in range(60, 69, 2)])
    # 長いテーブルといす（2列）
    for row, (y, w) in enumerate([(112, 6), (146, 8)]):
        x0 = -10 + row * 12
        s.box(x0, y, x0 + 220, y + w, '#f6f4ee', shade=('#d4d0c0', 0)).box(x0 + 6, y + w, x0 + 10, y + w + 20, '#78787e').box(x0 + 206, y + w, x0 + 210, y + w + 20, '#78787e')
        for cx in range(x0 + 16, x0 + 210, 30):
            s.box(cx, y - 10, cx + 16, y, '#e69646')
            s.box(cx + 2, y - 3, cx + 14, y + 1, '#b2b6ba', line=False)
    # トレーとどんぶり
    s.box(40, 108, 64, 112, '#c4a070').circle(52, 106, 5, '#f6f4ee')
    s.box(128, 142, 152, 146, '#c4a070').circle(140, 140, 5, '#f6f4ee')
    # 観葉植物
    s.box(290, 150, 310, 172, '#c06848').circle(300, 140, 13, '#569c54', shade='#3c7840')
    return s

# ---- 研修室（OJT）----
def training():
    s = Scene(seed=44)
    s.fill(0, 0, 320, 110, '#e4d6ac').fill(0, 0, 320, 10, '#eee8d6').hline(0, 319, 10)
    # スクリーン
    s.box(84, 14, 236, 92, '#f6f6f0')
    s.fill(88, 18, 233, 28, '#4062ba')
    s.fill(94, 21, 160, 25, '#f6f6f0')
    for i, y in enumerate(range(36, 86, 10)):
        s.fill(98, y, 102, y + 3, '#cc4640'); s.hline(108, 108 + [100, 80, 110, 70, 92][i], y + 1, '#6c7482', jit=False)
    s.box(78, 10, 242, 15, '#b2b6ba')
    # プロジェクター（天井から）
    s.vline(160, 0, 8, '#78787e', jit=False)
    # 窓（ブラインド）
    s.box(254, 18, 312, 92, '#eceadc')
    for y in range(22, 92, 4): s.hline(255, 311, y, '#d4d0c0', jit=False)
    s.box(10, 30, 66, 70, '#f6f4ee')
    for i, y in enumerate(range(38, 66, 7)): s.hline(16, 16 + [40, 30, 44, 24][i], y, ['#4062ba', '#cc4640', '#46965a', '#4062ba'][i], jit=False)
    s.fill(0, 108, 320, 180, '#7c8ea4').dith(0, 108, 320, 180, '#7c8ea4', '#6c7e94', 'checker').hline(0, 319, 108)
    # 机の列（うしろから見たノートパソコン）
    for y, x0, n, w in [(118, 30, 4, 56), (146, 6, 4, 72)]:
        s.box(x0, y, x0 + n * (w + 8) - 8 + 20, y + 8, '#dec092', shade=('#cca874', 0))
        for i in range(n):
            x = x0 + 10 + i * (w + 8)
            s.box(x + 8, y - 14, x + 34, y, '#b2b6ba').fill(x + 19, y - 9, x + 23, y - 5, '#f6f6f0')
            s.box(x + 2, y + 8, x + 24, y + 26, '#4a547e')
    return s

# ---- 社内のサーバ室 ----
def server():
    s = Scene(seed=45)
    s.fill(0, 0, 320, 180, '#b2b6ba')
    s.fill(0, 0, 320, 120, '#c4c8cc').dith(0, 0, 320, 120, '#c4c8cc', '#b8bcc2', 'sparse').hline(0, 119, 120).hline(0, 319, 120)
    # ケーブルラック
    s.box(-2, 6, 322, 12, '#969aa0')
    for x, c in [(30, '#4062ba'), (34, '#cc4640'), (38, '#f0c86e'), (150, '#4062ba'), (154, '#46965a')]:
        s.vline(x, 12, 20, '#402c2c', jit=False).fill(x - 1, 12, x + 1, 20, c)
    # ラック
    racks = list(range(10, 270, 46))
    for rx in racks:
        s.box(rx, 18, rx + 40, 122, '#343842', shade=('#2a2e38', 4))
        for uy in range(24, 116, 9):
            s.box(rx + 4, uy, rx + 34, uy + 6, '#4a4e5c')
    def leds(img, k):
        r = np.random.default_rng(77)
        for rx in racks:
            for uy in range(24, 116, 9):
                for j in range(3):
                    on = r.random()
                    blink = r.integers(0, 3)
                    if on < 0.8 and blink != k:
                        img[uy + 2:uy + 4, rx + 8 + j * 5:rx + 10 + j * 5] = hexc(['#5ad278', '#5ad278', '#f0b43c'][j])
    s.fn(leds)
    # 床（すき間のあるパネル）
    s.fill(0, 122, 320, 180, '#d2d4d6')
    for y in (122, 140, 162): s.hline(0, 319, y, '#969aa0', jit=False)
    for x in range(0, 330, 40): s.vline(x, 122, 179, '#969aa0', jit=False)
    s.dith(40, 141, 80, 162, '#d2d4d6', '#a4a8ae', 'sparse').dith(200, 141, 240, 162, '#d2d4d6', '#a4a8ae', 'sparse')
    # エアコンの風（右下）
    s.box(296, 70, 322, 124, '#e8ecf0').fill(300, 76, 318, 78, '#969aa0').fill(300, 82, 318, 84, '#969aa0')
    return s

if __name__ == '__main__':
    out = []
    for name, fn in [('bg_park_spring.gif', park), ('bg_diner.gif', diner), ('bg_cafeteria.gif', cafeteria), ('bg_training_room.gif', training), ('bg_server_room.gif', server)]:
        print(name, fn().save(name)); out.append(name)
    sheet(out, OUT + 'sheet_a.png', cols=2, scale=0.5)
