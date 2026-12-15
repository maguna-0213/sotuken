# タイトルの「用語図鑑」「エンディング一覧」ボタンを作る（もとの CGモード のボタンから、アイコンと文字だけ描きかえる）
#   python3 make_title_buttons.py <data/image/title のフォルダ>
#   通常 / マウスが乗ったとき / 選んだとき（キー操作）の3枚ずつ: button_zukan(,2,3).png / button_ending(,2,3).png
import sys
from PIL import Image, ImageDraw, ImageFont, ImageFilter
D = sys.argv[1]
FONT = '/usr/share/fonts/opentype/noto/NotoSansCJK-Black.ttc'

def dark(c, k): return tuple(int(v * k) for v in c[:3]) + (255,)

def erase(im):
    """アイコンと文字を消す。ボタンの内側（12〜61行目）は、左の濃い部分（20px ごとの水玉）と、右の明るい部分（1色）に
    斜めの線（x = 101 + y）で分かれているので、行ごとに、文字のないところをくり返して貼る"""
    px = im.load(); src = im.copy(); sp = src.load()
    for y in range(12, 62):
        xs = 101 + y
        rx = 320 if 18 <= y <= 55 else xs + 8   # 右の明るい部分の色をとる場所（上下の端の行は、右の丸いふちにかからないところ）
        for x in range(50, 322):
            px[x, y] = sp[20 + (x - 20) % 20, y] if x < xs else sp[rx, y]
    return sp[30, 37][:3]

def draw_icon(d, kind, fill, edge, ox=57, oy=17):
    if kind == 'book':   # 開いた本
        d.polygon([(ox, oy + 4), (ox + 18, oy + 8), (ox + 18, oy + 36), (ox, oy + 32)], fill=fill, outline=edge, width=3)
        d.polygon([(ox + 36, oy + 4), (ox + 18, oy + 8), (ox + 18, oy + 36), (ox + 36, oy + 32)], fill=fill, outline=edge, width=3)
        for k in range(3):
            d.line([(ox + 5, oy + 13 + k * 6), (ox + 14, oy + 15 + k * 6)], fill=edge, width=2)
            d.line([(ox + 31, oy + 13 + k * 6), (ox + 22, oy + 15 + k * 6)], fill=edge, width=2)
    else:                # 旗（ゴール）
        d.rectangle([ox + 4, oy + 2, ox + 8, oy + 38], fill=fill, outline=edge, width=2)
        d.polygon([(ox + 8, oy + 4), (ox + 36, oy + 10), (ox + 8, oy + 22)], fill=fill, outline=edge, width=3)
        d.ellipse([ox + 2, oy + 33, ox + 14, oy + 40], fill=fill, outline=edge, width=2)

def make(base, out, text, icon, size):
    im = Image.open(f'{D}/{base}.png').convert('RGBA')
    bgL = erase(im)
    purple = base.endswith('3')
    edge = dark(bgL, 0.62); shadow = dark(bgL, 0.5)
    fill = (110, 210, 180, 255) if purple else (252, 205, 222, 255)
    lay = Image.new('RGBA', im.size, (0, 0, 0, 0)); d = ImageDraw.Draw(lay)
    # 影 → 本体
    sh = Image.new('RGBA', im.size, (0, 0, 0, 0)); ds = ImageDraw.Draw(sh)
    draw_icon(ds, icon, shadow, shadow, 57, 20)
    f = ImageFont.truetype(FONT, size, index=0)
    tw = d.textlength(text, font=f); tx = 126 + max(0, (190 - tw) / 2); ty = 37
    ds.text((tx, ty + 3), text, font=f, fill=shadow, anchor='lm', stroke_width=5, stroke_fill=shadow)
    lay.alpha_composite(sh)
    draw_icon(d, icon, fill, edge)
    d.text((tx, ty), text, font=f, fill=(255, 255, 255, 255), anchor='lm', stroke_width=5, stroke_fill=edge)
    im.alpha_composite(lay)
    im.save(f'{D}/{out}.png')

for suf in ['', '2', '3']:
    make('button_cg' + suf, 'button_zukan' + suf, '用語図鑑', 'book', 31)
    make('button_cg' + suf, 'button_ending' + suf, 'エンディング一覧', 'flag', 24)
print('ok')
