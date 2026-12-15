# 今ある背景の差分（その2）：監視室の夜・休憩スペースと自席オフィスの窓の季節
from lib import *
def recolor_in(frame, mapping, box):
    x0, y0, x1, y1 = box; f = frame.copy(); sub = frame[y0:y1, x0:x1]; dst = f[y0:y1, x0:x1]
    for s, d in mapping.items(): dst[(sub == hexc(s)).all(2)] = hexc(d)
    return f
def flakes(frames, box, n, cols, drift, seed, only=None):
    x0, y0, x1, y1 = box; r = np.random.default_rng(seed)
    ps = [(r.uniform(x0, x1), r.uniform(y0, y1), cols[r.integers(len(cols))]) for _ in range(n)]
    out = []
    for k, f in enumerate(frames):
        g = f.copy()
        for x, y, c in ps:
            xx = int(x0 + (x - x0 + drift[0] * k) % (x1 - x0)); yy = int(y0 + (y - y0 + drift[1] * k) % (y1 - y0))
            if only is None or any((g[yy, xx] == hexc(o)).all() for o in only): g[yy, xx] = hexc(c)
        out.append(g)
    return out

# 監視室の夜：部屋の明かりを消して、画面の光だけ（第4章の夜の当番）
mon = load('bg_monitor.gif')
night = [recolor(f, {'#3e4458': '#1c2034', '#2c3040': '#12162a', '#343a4e': '#181c30', '#646a78': '#2c3040', '#585e6c': '#252a38',
                     '#787e8c': '#363c4c', '#d2d4d6': '#6c8a7c', '#969aa0': '#46584e', '#e8ecf0': '#7e968a', '#4a547e': '#232a46',
                     '#384064': '#1c2238', '#28282e': '#101216'}) for f in mon]
print('monitor_night', save(night, 'bg_monitor_night.gif'))

# 休憩スペース：窓の外の季節（夏・冬）
bs = load('bg_break_space.gif'); WIN = (10, 24, 106, 97)
sky_only = ['#9ccce8', '#b8dcf0', '#c4d0dc', '#d4dae2', '#5cb4ea', '#8ccaf0']
summer = [recolor_in(f, {'#9ccce8': '#5cb4ea', '#b8dcf0': '#8ccaf0'}, WIN) for f in bs]
winter = [recolor_in(f, {'#9ccce8': '#c4cad4', '#b8dcf0': '#d4d8e0', '#f8f8f4': '#e6eaf0', '#687a92': '#8a96a8', '#7c8ea4': '#9aa6b6'}, WIN) for f in bs]
winter = flakes(winter, (14, 27, 102, 94), 70, ['#ffffff', '#f2f4f8'], (1, 4), 21)
print('break_space_summer', save(summer, 'bg_break_space_summer.gif'))
print('break_space_winter', save(winter, 'bg_break_space_winter.gif'))

# 自席のあるオフィス（朝）：窓の外の季節（夏・冬）
of = load('bg_office.gif'); OW = (14, 24, 120, 96)
osummer = [recolor_in(f, {'#9ccce8': '#5cb4ea'}, OW) for f in of]
owinter = [recolor_in(f, {'#9ccce8': '#c4cad4', '#687a92': '#8a96a8', '#7c8ea4': '#9aa6b6', '#f8f8f4': '#e6eaf0'}, OW) for f in of]
owinter = flakes(owinter, (18, 49, 116, 92), 60, ['#ffffff', '#f2f4f8'], (1, 4), 22)
print('office_summer', save(osummer, 'bg_office_summer.gif'))
print('office_winter', save(owinter, 'bg_office_winter.gif'))
sheet(['bg_monitor_night.gif', 'bg_break_space_summer.gif', 'bg_break_space_winter.gif', 'bg_office_summer.gif', 'bg_office_winter.gif'], OUT + 'sheet_v2.png')
