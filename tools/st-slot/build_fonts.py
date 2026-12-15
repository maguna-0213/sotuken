# ST機で使う文字だけが入ったフォントの部品（unicode-range ごとの woff2）を選んで、fonts/ にコピーし fonts.css を作る
import re, sys, os, shutil, glob
st_dir = sys.argv[1]; nm = sys.argv[2]
chars = set()
for f in glob.glob(os.path.join(st_dir, 'st_*.js')):
    chars |= set(open(f, encoding='utf-8').read())
chars |= set('0123456789０１２３４５６７８９ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+-×/!！?？…・、。「」（）()［］[]:：%％')
cps = {ord(c) for c in chars if ord(c) > 32}
def ranges(s):
    out = []
    for part in s.split(','):
        part = part.strip().upper().replace('U+', '')
        if '-' in part: a, b = part.split('-'); out.append((int(a, 16), int(b, 16)))
        else: out.append((int(part, 16), int(part, 16)))
    return out
out_dir = os.path.join(st_dir, 'fonts'); os.makedirs(out_dir, exist_ok=True)
# 前に作った部品だけ消す（LICENSE.txt は残す）
for f in glob.glob(os.path.join(out_dir, '*.woff2')) + glob.glob(os.path.join(out_dir, 'fonts.css')): os.remove(f)
css = ['/* ST機の文字（必要な部分だけ）。フォントはすべて SIL Open Font License（Fontsource から） */']
total = 0
for pkg, weights in [('dela-gothic-one', ['400']), ('yuji-syuku', ['400']), ('orbitron', ['700', '900']), ('rajdhani', ['600', '700']), ('m-plus-1p', ['800'])]:
    for w in weights:
        src = open(os.path.join(nm, pkg, w + '.css'), encoding='utf-8').read()
        for block in re.findall(r'@font-face\s*\{.*?\}', src, re.S):
            ur = re.search(r'unicode-range:\s*([^;]+);', block)
            rs = ranges(ur.group(1)) if ur else [(0, 0x10ffff)]
            if not any(a <= c <= b for c in cps for a, b in rs): continue
            fn = re.search(r'url\(\./files/([^)]+\.woff2)\)', block).group(1)
            shutil.copy(os.path.join(nm, pkg, 'files', fn), os.path.join(out_dir, fn)); total += os.path.getsize(os.path.join(out_dir, fn))
            b2 = re.sub(r'src:[^;]+;', "src: url(./%s) format('woff2');" % fn, block).replace('font-display: swap', 'font-display: block')
            css.append(b2)
open(os.path.join(out_dir, 'fonts.css'), 'w', encoding='utf-8').write('\n'.join(css) + '\n')
print('files', len(glob.glob(os.path.join(out_dir, '*.woff2'))), 'bytes', total)
