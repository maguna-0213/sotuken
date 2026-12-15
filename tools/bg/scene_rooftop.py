# 屋上（夏の昼休み）と、その冬の差分
from draw import *
from lib import recolor, save as save_frames, sheet
import numpy as np

def city(s, y_base, cols, seed):
    r = np.random.default_rng(seed); x = -4
    while x < 320:
        w = int(r.integers(18, 34)); h = int(r.integers(22, 52)); c = cols[int(r.integers(len(cols)))]
        s.box(x, y_base - h, x + w, y_base + 4, c, line=True)
        for wy in range(y_base - h + 5, y_base - 2, 6):
            for wx in range(x + 4, x + w - 3, 6):
                s.fill(wx, wy, wx + 3, wy + 2, '#e2e8be')
        x += w + int(r.integers(-2, 3))

def fence(img, k, y0=88, y1=132):
    mesh = hexc('#5e8a74'); post = hexc('#4a6e5c'); rail = hexc('#6e9a84')
    for y in range(y0 + 3, y1):
        for x in range(0, 320):
            if (x + y) % 6 == 0 or (x - y) % 6 == 0: img[y, x] = mesh
    for x in range(10, 320, 44):
        img[y0:y1 + 8, x:min(320, x + 3)] = post
        if x + 3 < 320: img[y0:y1 + 8, x + 3] = hexc(LINE)
    img[y0:y0 + 3, :] = rail; img[y0 + 3, :] = hexc(LINE); img[y0 - 1, :] = hexc(LINE)

def build(season='summer'):
    s = Scene(seed=31)
    # 空（上が濃く、下が薄い）
    s.fill(0, 0, 320, 120, '#6cbcec').dith(0, 40, 320, 70, '#6cbcec', '#94d0f2', 'checker').fill(0, 70, 320, 120, '#94d0f2')
    # 入道雲
    for (cx, cy, r) in [(70, 46, 16), (88, 36, 20), (110, 44, 15), (96, 54, 14), (230, 30, 10), (244, 26, 12), (258, 32, 9)]:
        s.circle(cx, cy, r, '#fafaf8', line=False, shade='#dce8f0')
    # 遠くのビル
    city(s, 100, ['#7c8ea4', '#687a92', '#8e9cb0'], 5)
    # 屋上の床
    s.fill(0, 128, 320, 180, '#c4c4c4').dith(0, 128, 320, 180, '#c4c4c4', '#b0b0b4', 'diag')
    for y in (140, 156, 174):
        s.hline(0, 319, y, '#a2a2a8', jit=False)
    for x in range(0, 320, 40):
        s.vline(x + (0 if x % 80 else 20), 128, 179, '#a2a2a8', jit=False)
    s.hline(0, 319, 128)
    # 屋上のふち（低いコンクリートの壁）
    s.box(-2, 112, 322, 128, '#b0b0b4', line=True).dith(0, 113, 320, 128, '#b0b0b4', '#a2a2a8', 'diag')
    # フェンス
    s.fn(lambda img, k: fence(img, k))
    # 給水タンク
    s.box(22, 64, 66, 108, '#d6d2c8', shade=('#c2beb4', 8)).box(22, 60, 66, 66, '#c2beb4')
    for x in (26, 60): s.box(x, 108, x + 4, 138, '#78787e')
    s.hline(23, 65, 80, '#c2beb4', jit=False); s.hline(23, 65, 94, '#c2beb4', jit=False)
    # 塔屋（階段の出入口）
    s.box(250, 72, 319, 140, '#d6d2c8', shade=('#c2beb4', 10)).box(244, 66, 319, 74, '#b0b0b4')
    s.box(266, 96, 292, 140, '#8a96a8').box(268, 98, 290, 112, '#a4d2ec')
    s.px([(287, 120), (287, 121)], '#402c2c')
    # ベンチ
    s.box(120, 146, 200, 152, '#c8a474', shade=('#ba8c5c', 6)).box(120, 138, 200, 142, '#c8a474')
    for x in (126, 190): s.box(x, 152, x + 4, 166, '#78787e')
    # ベンチの上のお弁当とペットボトル
    s.box(140, 141, 156, 146, '#c83c3c').box(140, 139, 156, 141, '#f0ece2', line=False)
    s.box(170, 132, 175, 146, '#b8dcf0')
    # 植木鉢
    s.box(214, 150, 232, 166, '#c06848').circle(223, 142, 10, '#569c54', shade='#3c7840')
    fr = s.frames()
    if season == 'winter':
        mp = {'#6cbcec': '#c4cad4', '#94d0f2': '#d4d8e0', '#fafaf8': '#e6eaf0', '#dce8f0': '#d0d6e0', '#7c8ea4': '#8e9aac', '#687a92': '#7e8a9c',
              '#8e9cb0': '#9ea8b8', '#c4c4c4': '#eceff4', '#b0b0b4': '#dde2ea', '#a2a2a8': '#c8ced8', '#569c54': '#5e7c66', '#3c7840': '#4a6652',
              '#c8a474': '#d8c8b0', '#ba8c5c': '#c8b49a', '#a4d2ec': '#c4cad4'}
        fr = [recolor(f, mp) for f in fr]
        r = np.random.default_rng(9); ps = [(r.uniform(0, 320), r.uniform(0, 180)) for _ in range(160)]
        for k, f in enumerate(fr):
            for x, y in ps:
                xx, yy = int(x + k) % 320, int(y + 5 * k) % 180; f[yy, xx] = hexc('#ffffff')
    return fr
print('rooftop', save_frames(build('summer'), 'bg_rooftop.gif'))
# 冬の差分も作れる（いまは使っていないので、作らない）：build('winter')

