# 新しい背景を描く道具（320×180 のドット絵。輪郭線は3コマで少しゆれる）
import numpy as np
from lib import hexc, save, OUT
LINE = '#402c2c'   # 今の背景と同じ輪郭の色
W, H = 320, 180

class Scene:
    def __init__(self, seed=1):
        self.ops = []; self.seed = seed
    # ---- 登録（描く順番に積む）----
    def fill(self, x0, y0, x1, y1, c): self.ops.append(('fill', x0, y0, x1, y1, c)); return self
    def dith(self, x0, y0, x1, y1, c1, c2, pat='checker'): self.ops.append(('dith', x0, y0, x1, y1, c1, c2, pat)); return self
    def box(self, x0, y0, x1, y1, c=None, line=True, shade=None):
        self.ops.append(('box', x0, y0, x1, y1, c, line, shade, len(self.ops))); return self
    def hline(self, x0, x1, y, c=LINE, jit=True): self.ops.append(('hline', x0, x1, y, c, jit, len(self.ops))); return self
    def vline(self, x, y0, y1, c=LINE, jit=True): self.ops.append(('vline', x, y0, y1, c, jit, len(self.ops))); return self
    def poly(self, pts, c=None, line=True): self.ops.append(('poly', pts, c, line, len(self.ops))); return self
    def circle(self, cx, cy, r, c=None, line=True, shade=None): self.ops.append(('circle', cx, cy, r, c, line, shade, len(self.ops))); return self
    def px(self, pts, c): self.ops.append(('px', pts, c)); return self
    def fn(self, f): self.ops.append(('fn', f)); return self   # f(img, k) 自由に描く

    # ---- 描く ----
    def render(self, k):
        img = np.zeros((H, W, 3), np.uint8)
        for op in self.ops:
            getattr(self, '_' + op[0])(img, k, *op[1:])
        return img
    def frames(self, n=3): return [self.render(k) for k in range(n)]
    def save(self, name): return save(self.frames(), name)

    def _rng(self, k, i): return np.random.default_rng(self.seed * 100000 + i * 10 + k)
    @staticmethod
    def _set(img, x, y, c):
        if 0 <= x < W and 0 <= y < H: img[y, x] = c
    def _fill(self, img, k, x0, y0, x1, y1, c):
        img[max(0, y0):min(H, y1), max(0, x0):min(W, x1)] = hexc(c)
    def _dith(self, img, k, x0, y0, x1, y1, c1, c2, pat):
        a, b = hexc(c1), hexc(c2)
        for y in range(max(0, y0), min(H, y1)):
            for x in range(max(0, x0), min(W, x1)):
                if pat == 'checker': on = (x + y) % 2 == 0
                elif pat == 'diag': on = (x + y) % 4 == 0
                elif pat == 'diag2': on = (x - y) % 4 == 0
                elif pat == 'sparse': on = (x % 4 == 0 and y % 4 == 0) or (x % 4 == 2 and y % 4 == 2)
                elif pat == 'hstripe': on = y % 2 == 0
                elif pat == 'vstripe': on = x % 2 == 0
                else: on = False
                img[y, x] = b if on else a
    # ゆれる線：短い区切りごとに、たまに1ドットずれる／すきまが空く
    def _jline(self, img, k, i, x0, y0, x1, y1, c, jit=True):
        col = hexc(c); r = self._rng(k, i)
        horiz = abs(x1 - x0) >= abs(y1 - y0)
        n = max(abs(x1 - x0), abs(y1 - y0))
        if n == 0: self._set(img, x0, y0, col); return
        t = 0; off = 0
        while t <= n:
            seg = int(r.integers(3, 12)); gap = jit and r.random() < 0.06
            off = int(r.choice([0, 0, 0, 0, 1, -1])) if jit else 0
            for s in range(seg):
                if t > n: break
                x = round(x0 + (x1 - x0) * t / n); y = round(y0 + (y1 - y0) * t / n)
                if not gap or s > 1:
                    if horiz: self._set(img, x, y + off, col)
                    else: self._set(img, x + off, y, col)
                t += 1
    def _hline(self, img, k, x0, x1, y, c, jit, i): self._jline(img, k, i, x0, y, x1, y, c, jit)
    def _vline(self, img, k, x, y0, y1, c, jit, i): self._jline(img, k, i, x, y0, x, y1, c, jit)
    def _box(self, img, k, x0, y0, x1, y1, c, line, shade, i):
        if c: self._fill(img, k, x0, y0, x1 + 1, y1 + 1, c)
        if shade:   # 右側に、ななめの影（ディザ）
            sc, sw = shade
            self._dith(img, k, x1 - sw, y0 + 1, x1, y1, c, sc, 'diag')
        if line:
            self._jline(img, k, i * 4 + 0, x0, y0, x1, y0, LINE)
            self._jline(img, k, i * 4 + 1, x0, y1, x1, y1, LINE)
            self._jline(img, k, i * 4 + 2, x0, y0, x0, y1, LINE)
            self._jline(img, k, i * 4 + 3, x1, y0, x1, y1, LINE)
    def _poly(self, img, k, pts, c, line, i):
        if c:
            from PIL import Image, ImageDraw
            m = Image.new('1', (W, H), 0); ImageDraw.Draw(m).polygon(pts, fill=1)
            img[np.array(m)] = hexc(c)
        if line:
            for j in range(len(pts)):
                (ax, ay), (bx, by) = pts[j], pts[(j + 1) % len(pts)]
                self._jline(img, k, i * 50 + j, ax, ay, bx, by, LINE)
    def _circle(self, img, k, cx, cy, r, c, line, shade, i):
        yy, xx = np.mgrid[0:H, 0:W]; d = (xx - cx) ** 2 + (yy - cy) ** 2
        inside = d <= r * r
        if c: img[inside] = hexc(c)
        if shade:
            sc = hexc(shade); m = inside & ((xx - cx) + (yy - cy) > r * 0.3) & (((xx + yy) % 2) == 0); img[m] = sc
        if line:
            rr = self._rng(k, i); ring = inside & (d > (r - 1) ** 2)
            ys, xs = np.where(ring)
            for x, y in zip(xs, ys):
                ang = int((np.arctan2(y - cy, x - cx) + np.pi) * 4)
                o = [0, 0, 0, 1][(ang * 7 + k * 3 + int(rr.integers(0, 2))) % 4]
                if o: x += int(np.sign(x - cx)); y += int(np.sign(y - cy))
                self._set(img, x, y, hexc(LINE))
    def _px(self, img, k, pts, c):
        for (x, y) in pts: self._set(img, x, y, hexc(c))
    def _fn(self, img, k, f): f(img, k)
