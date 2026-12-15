# 会社の前（bg_company_front）の差分：春・夏・秋・冬・夕方・夜
from lib import *
import scipy.ndimage as ndi
base = load('bg_company_front.gif')
rng = np.random.default_rng(7)

def windows_mask(f):
    m = (f == hexc('#78aad2')).all(2) | (f == hexc('#bedef0')).all(2)
    lab, n = ndi.label(ndi.binary_dilation(m, iterations=1))
    return lab * m, n
def lit_windows(f, rate, seed):
    # 窓の真ん中の位置で「明かりをつけるか」を決める（コマごとに番号が変わっても、同じ窓が光る）
    lab, n = windows_mask(f); r = np.random.default_rng(seed); out = np.zeros(lab.shape, bool)
    for i in range(1, n + 1):
        ys, xs = np.where(lab == i)
        if len(xs) < 20: continue
        key = (int(xs.mean()) // 8) * 1000 + int(ys.mean()) // 8
        if np.random.default_rng(seed * 100000 + key).random() < rate: out |= (lab == i)
    return out

def particles(frames, n, colors, region, drift, seed, size=(1, 2)):
    r = np.random.default_rng(seed)
    x0, y0, x1, y1 = region
    ps = [(r.uniform(x0, x1), r.uniform(y0, y1), colors[r.integers(len(colors))], r.integers(size[0], size[1] + 1)) for _ in range(n)]
    out = []
    for k, f in enumerate(frames):
        g = f.copy()
        for (x, y, c, s) in ps:
            xx = int(x + drift[0] * k) % 320; yy = int(y + drift[1] * k)
            if 0 <= yy < 180 - s:
                g[yy:yy + 1, xx:xx + s] = hexc(c)
                if s > 1: g[yy + 1:yy + 2, xx:xx + 1] = hexc(c)
        out.append(g)
    return out

def build(mapping, extra=None):
    fr = [recolor(f, mapping) for f in base]
    if extra: fr = extra(fr)
    return fr

# 春：桜の木と、舞う花びら（第1章・4月／第6章・3月）
spring = build({'#5aa05a': '#f2b8c8', '#46824a': '#de96ac'},
               lambda fr: particles(fr, 90, ['#f8d4de', '#f2b8c8', '#e8a0b4'], (0, 0, 320, 170), (5, 4), 1, size=(2, 2)))
# 夏：濃い青空と、濃い緑（第3章・7月）
summer = build({'#a4d2ec': '#6cbcec', '#cce4f4': '#94d0f2', '#5aa05a': '#3e9448', '#46824a': '#2e763a', '#509650': '#3e8a44'})
# 秋：赤や黄色の木と、落ち葉（第5章・11月）
autumn = build({'#a4d2ec': '#b4d6ea', '#5aa05a': '#e4943c', '#46824a': '#c4602e', '#509650': '#8c8a44'},
               lambda fr: particles(fr, 40, ['#e4943c', '#c4602e', '#e8b84a'], (0, 40, 320, 170), (3, 3), 2))
# 冬：くもり空・雪の積もった木・雪（第6章・1月）
def snow(fr):
    return particles(fr, 150, ['#ffffff', '#f4f6fa'], (0, -10, 320, 175), (1, 5), 3, size=(1, 2))
winter = build({'#a4d2ec': '#c4cad4', '#cce4f4': '#d4d8e0', '#fafaf8': '#e4e8ee', '#5aa05a': '#eef2f8', '#46824a': '#c8d2e0',
                '#509650': '#e6ecf4', '#c4c4c4': '#eceff4', '#b0b0b4': '#d8dde6', '#e6d6b4': '#e2e6ee', '#78aad2': '#8aa2b8', '#bedef0': '#c4d4e2'}, snow)
# 夕方：帰るときの、オレンジの空
evening = build({'#a4d2ec': '#f0a46e', '#cce4f4': '#f6c48e', '#fafaf8': '#f8dcb4', '#d6d2c8': '#d2b8a4', '#c2beb4': '#b89e8c',
                 '#78aad2': '#e8a070', '#bedef0': '#f6cc9c', '#5aa05a': '#6a8a4a', '#46824a': '#527040', '#509650': '#5e7c44',
                 '#c4c4c4': '#b8a898', '#b0b0b4': '#a49486', '#e6d6b4': '#d4b896', '#96c4dc': '#d8a684', '#78a0ba': '#b88a70', '#d6ecf6': '#f2d2b4',
                 '#969aa2': '#8e7c76', '#aaacb4': '#a89088', '#b0b0b2': '#a8968c', '#78787e': '#6e6060'})
# 夜：暗い空・星・ところどころ明かりのついた窓・ロビーの明かり
def night_extra(fr):
    out = []
    for k, f in enumerate(fr):
        g = f.copy()
        g[lit_windows(base[k], 0.3, 11)] = hexc('#f2d282')
        # 星（空の色のところだけ。コマごとに少しまたたく）
        rs = np.random.default_rng(5)
        for _ in range(60):
            x, y = rs.integers(0, 320), rs.integers(0, 60)
            if (g[y, x] == hexc('#161a38')).all() or (g[y, x] == hexc('#1e2448')).all():
                if (rs.random() < 0.85) or k == 1: g[y, x] = hexc('#faf4d2')
        out.append(g)
    return out
night = build({'#a4d2ec': '#161a38', '#cce4f4': '#1e2448', '#fafaf8': '#1e2448', '#d6d2c8': '#4e4c5c', '#c2beb4': '#42404e',
               '#78aad2': '#2a3050', '#bedef0': '#343c5e', '#5aa05a': '#2c4a3a', '#46824a': '#223a2e', '#509650': '#2a4636', '#825a3c': '#4a3a30',
               '#c4c4c4': '#464654', '#b0b0b4': '#40424c', '#e6d6b4': '#525460', '#78787e': '#2e2e38',
               '#96c4dc': '#e8d49a', '#78a0ba': '#c8b47c', '#d6ecf6': '#f6ecc4', '#969aa2': '#5a5a68', '#aaacb4': '#5e5e6c', '#b0b0b2': '#5a5a66',
               '#969696': '#3c3c48', '#3c4254': '#242838'}, night_extra)
for name, fr in [('bg_company_front_spring.gif', spring), ('bg_company_front_summer.gif', summer), ('bg_company_front_autumn.gif', autumn),
                 ('bg_company_front_winter.gif', winter), ('bg_company_front_evening.gif', evening), ('bg_company_front_night.gif', night)]:
    print(name, save(fr, name))
sheet(['bg_company_front_spring.gif', 'bg_company_front_summer.gif', 'bg_company_front_autumn.gif', 'bg_company_front_winter.gif', 'bg_company_front_evening.gif', 'bg_company_front_night.gif'], OUT + 'sheet_front.png')
