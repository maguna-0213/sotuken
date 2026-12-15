# 背景づくりの道具：今の背景（320×180 を 4 倍、3コマ）を読み書きする
import numpy as np
from PIL import Image
import os
_HERE = os.path.dirname(os.path.abspath(__file__))
BG = os.path.join(_HERE, '..', '..', 'data', 'bgimage') + '/'   # 今の背景（読むだけ）
OUT = os.path.join(_HERE, 'out') + '/'                          # 作った背景の置き場（確かめてから data/bgimage へコピーする）
os.makedirs(OUT, exist_ok=True)
def load(name):
    im = Image.open(BG + name); frames = []
    for k in range(im.n_frames):
        im.seek(k); frames.append(np.array(im.convert('RGB'))[::4, ::4].copy())
    return frames
def save(frames, name, duration=200):
    ims = [Image.fromarray(f.astype(np.uint8)).resize((1280, 720), Image.NEAREST) for f in frames]
    # 3コマで同じパレットを使う
    allpix = np.concatenate([f.reshape(-1, 3) for f in frames])
    cols = np.unique(allpix, axis=0)
    assert len(cols) <= 256, len(cols)
    pal = Image.new('P', (1, 1)); flat = cols.flatten().tolist() + [0] * (768 - cols.size); pal.putpalette(flat)
    ps = [im.quantize(palette=pal, dither=Image.Dither.NONE) for im in ims]
    ps[0].save(name if name.startswith('/') else OUT + name, save_all=True, append_images=ps[1:], duration=duration, loop=0, disposal=1)
    return len(cols)
def hexc(h): h = h.lstrip('#'); return np.array([int(h[i:i+2], 16) for i in (0, 2, 4)], np.uint8)
def recolor(frame, mapping):
    f = frame.copy()
    for src, dst in mapping.items():
        m = (frame == hexc(src)).all(2); f[m] = hexc(dst)
    return f
def sheet(names, out, cols=2, scale=0.5):
    ims = [Image.open(n if n.startswith('/') else OUT + n).convert('RGB') for n in names]
    w, h = int(1280 * scale), int(720 * scale); rows = (len(ims) + cols - 1) // cols
    c = Image.new('RGB', (w * cols, h * rows), (0, 0, 0))
    for i, im in enumerate(ims): c.paste(im.resize((w, h), Image.NEAREST), ((i % cols) * w, (i // cols) * h))
    c.save(out)
