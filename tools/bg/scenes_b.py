# 新しい場所の背景（その2）：エレベーターホール・駅のホーム・給湯室・小会議室
from draw import *
from scenes_a import city
from lib import sheet
import numpy as np

# ---- エレベーターホール（朝の出社）----
def elevator():
    s = Scene(seed=51)
    s.fill(0, 0, 320, 128, '#e8e4da').dith(0, 0, 320, 128, '#e8e4da', '#ded8cc', 'sparse')
    s.fill(0, 0, 320, 10, '#d6d2be').hline(0, 319, 10)
    for x in (52, 266):
        s.box(x - 10, 4, x + 10, 8, '#fffce4', line=False)
    # エレベーター2台
    for ex in (48, 188):
        s.box(ex - 6, 22, ex + 90, 128, '#c4c2b6', shade=('#b2b0a4', 4))
        s.box(ex, 34, ex + 84, 128, '#b2b6ba')
        s.vline(ex + 42, 34, 128)
        s.dith(ex + 1, 35, ex + 12, 127, '#b2b6ba', '#d2d4d6', 'diag2').dith(ex + 43, 35, ex + 54, 127, '#b2b6ba', '#d2d4d6', 'diag2')
        # 階の表示
        s.box(ex + 26, 24, ex + 58, 32, '#343842')
    def floor_num(img, k):
        # 左は上ってくる（矢印が点滅）、右は止まっている
        for ex, lit in ((48, k != 2), (188, True)):
            img[27:30, ex + 32:ex + 36] = hexc('#f0b43c') if lit else hexc('#343842')
            img[26:31, ex + 44:ex + 46] = hexc('#f0b43c'); img[26:31, ex + 48:ex + 50] = hexc('#f0b43c')
    s.fn(floor_num)
    # 呼び出しボタン
    s.box(146, 70, 160, 92, '#d2d4d6').circle(153, 77, 2, '#f6f6f0').circle(153, 85, 2, '#f0b43c')
    # 会社の名前の板（文字の代わりに線）
    s.box(286, 40, 318, 64, '#4a547e')
    s.hline(291, 312, 48, '#f6f6f0', jit=False).hline(291, 304, 55, '#f6f6f0', jit=False)
    # 床（つやのあるタイル）
    s.fill(0, 128, 320, 180, '#a8a49a').dith(0, 128, 320, 180, '#a8a49a', '#b8b4aa', 'checker').hline(0, 319, 128)
    for y in (142, 160): s.hline(0, 319, y, '#969288', jit=False)
    s.dith(52, 129, 130, 150, '#a8a49a', '#c8c4ba', 'vstripe').dith(192, 129, 270, 150, '#a8a49a', '#c8c4ba', 'vstripe')
    # 観葉植物
    s.box(8, 112, 30, 140, '#c06848').circle(19, 98, 14, '#569c54', shade='#3c7840').circle(12, 88, 8, '#569c54')
    return s

# ---- 駅のホーム（朝）----
def station():
    s = Scene(seed=52)
    s.fill(0, 0, 320, 120, '#a4d2ec').dith(0, 20, 320, 46, '#a4d2ec', '#cce4f4', 'checker').fill(0, 46, 320, 120, '#cce4f4')
    city(s, 98, ['#a0aec0', '#8e9cb0', '#b4bfcc'], 12, 16, 50)
    # 向かいのホームと線路
    s.box(-2, 96, 322, 104, '#b0b0b4')
    s.fill(0, 104, 320, 128, '#6e6058').dith(0, 104, 320, 128, '#6e6058', '#7e7066', 'sparse')
    for y in (110, 120): s.hline(0, 319, y, '#b2b6ba', jit=False).hline(0, 319, y + 1, '#78787e', jit=False)
    for x in range(4, 320, 12): s.fill(x, 108, x + 6, 124, '#5a4c44')
    for y in (110, 120): s.hline(0, 319, y, '#c4c8cc', jit=False)
    # 屋根と柱
    s.poly([(-2, 0), (322, 0), (322, 14), (-2, 22)], '#d6d2c8')
    s.hline(0, 319, 22, '#402c2c')
    for x in (40, 180, 300): s.box(x, 14, x + 6, 150, '#b2b6ba', shade=('#969aa0', 2))
    # 駅名の看板
    s.box(84, 30, 164, 50, '#f6f6f0').fill(85, 44, 163, 49, '#46965a')
    s.hline(104, 144, 37, '#402c2c', jit=False).hline(110, 138, 39, '#402c2c', jit=False)
    s.vline(98, 22, 30).vline(150, 22, 30)
    # 時刻の表示
    s.box(210, 30, 278, 48, '#343842')
    s.hline(216, 250, 35, '#f0b43c', jit=False).hline(216, 262, 42, '#5ad278', jit=False)
    # ホーム（手前）と黄色い点字ブロック
    s.box(-2, 128, 322, 182, '#c4c4c4').dith(0, 129, 320, 180, '#c4c4c4', '#b0b0b4', 'diag')
    s.fill(0, 136, 320, 142, '#f0c86e').dith(0, 136, 320, 142, '#f0c86e', '#e0b450', 'checker')
    s.hline(0, 319, 136).hline(0, 319, 142, '#c8a050', jit=False)
    # ベンチ
    s.box(220, 150, 290, 156, '#5a6eaa').box(220, 140, 290, 145, '#5a6eaa')
    for x in (226, 280): s.box(x, 156, x + 4, 170, '#78787e')
    return s

# ---- 給湯室 ----
def kitchen():
    s = Scene(seed=53)
    s.fill(0, 0, 320, 180, '#eee8d6')
    # タイルの壁（流しのうしろ）
    s.fill(0, 60, 320, 104, '#f2f2ec')
    for y in range(60, 104, 8): s.hline(0, 319, y, '#d6d6ce', jit=False)
    for x in range(0, 320, 8): s.vline(x, 60, 104, '#d6d6ce', jit=False)
    # つり戸棚
    s.box(10, 10, 200, 50, '#f6f4ee', shade=('#e4e0d4', 6))
    for x in (73, 136): s.vline(x, 10, 50)
    for x in (66, 80, 129, 143): s.fill(x, 40, x + 2, 44, '#969aa0')
    # 小さな窓
    s.box(222, 12, 300, 52, '#9ccce8')
    s.vline(261, 12, 52).dith(223, 13, 299, 30, '#9ccce8', '#b8dcf0', 'checker')
    # 流し台
    s.box(-2, 104, 230, 112, '#d2d4d6').box(-2, 112, 230, 180, '#c8a474', shade=('#ba8c5c', 8))
    for x in (74, 150): s.vline(x, 112, 180)
    for x in (66, 82, 142, 158): s.fill(x, 120, x + 2, 132, '#967860')
    s.box(20, 104, 70, 110, '#a4a8ae')
    s.box(40, 84, 44, 104, '#b2b6ba').box(40, 82, 58, 86, '#b2b6ba')
    # コーヒーメーカー（ミニゲームでおなじみ）
    s.box(100, 70, 132, 104, '#343842', shade=('#2a2e38', 4)).box(106, 88, 126, 102, '#4a4e5c')
    s.box(110, 94, 122, 103, '#9ccce8').fill(111, 99, 121, 103, '#6e4632')
    s.fill(104, 74, 108, 77, '#cc4640').fill(112, 74, 116, 77, '#5ad278')
    s.fn(lambda img, k: [img.__setitem__((y, 116 + ((y + k) // 3) % 3), hexc('#ffffff')) for y in range(58, 68, 2)])
    # ポットとマグカップ
    s.box(150, 84, 170, 104, '#f6f6f0').box(154, 80, 166, 84, '#cc4640')
    for i, x in enumerate((182, 196, 210)): s.box(x, 94, x + 10, 104, ['#f6f6f0', '#f0c86e', '#5a6eaa'][i])
    # 冷蔵庫
    s.box(240, 56, 312, 180, '#f6f6f0', shade=('#e4e4dc', 8))
    s.hline(240, 312, 110).fill(246, 72, 250, 96, '#b2b6ba').fill(246, 120, 250, 150, '#b2b6ba')
    s.box(270, 70, 286, 84, '#fae66e').box(288, 74, 302, 88, '#fabebe')
    return s

# ---- 小会議室 ----
def small_meeting():
    s = Scene(seed=54)
    s.fill(0, 0, 320, 120, '#e4e8ec').fill(0, 0, 320, 10, '#eee8d6').hline(0, 319, 10)
    # 壁のテレビ（グラフ）
    s.box(100, 20, 220, 86, '#24262e')
    s.box(104, 24, 216, 82, '#f6f6f0', line=False)
    for i, h in enumerate([20, 30, 26, 40, 36, 48]): s.fill(114 + i * 16, 76 - h, 124 + i * 16, 76, ['#4062ba', '#4062ba', '#4062ba', '#46965a', '#46965a', '#cc4640'][i])
    s.hline(110, 210, 77, '#6c7482', jit=False)
    s.vline(160, 86, 96, '#78787e', jit=False)
    # すりガラスの壁（左）
    s.box(-2, 14, 80, 120, '#c8dce4')
    s.dith(0, 50, 80, 70, '#c8dce4', '#f6f6f0', 'hstripe')
    s.vline(40, 14, 120)
    # 時計とホワイトボード（右）
    s.circle(250, 32, 10, '#f6f6f0').px([(250, 26), (250, 27), (250, 28), (250, 29), (250, 30), (250, 31), (251, 32), (252, 32), (253, 32)], '#402c2c')
    s.box(236, 50, 316, 108, '#f6f6f0').hline(242, 290, 60, '#4062ba', jit=False).hline(242, 300, 70, '#cc4640', jit=False).hline(242, 280, 80, '#46965a', jit=False)
    s.fill(0, 120, 320, 180, '#8a7a6a').dith(0, 120, 320, 180, '#8a7a6a', '#7a6a5c', 'checker').hline(0, 319, 120)
    # まるいテーブルといす
    for (cx, cy) in [(90, 122), (230, 122)]:
        s.box(cx - 10, cy - 10, cx + 10, cy + 4, '#5a6eaa')
    s.poly([(80, 136), (240, 136), (262, 152), (58, 152)], '#e6d6b4')
    s.box(58, 152, 262, 158, '#cca874')
    s.box(156, 158, 164, 176, '#78787e').box(130, 174, 190, 178, '#78787e')
    for (cx, cy) in [(40, 150), (280, 150)]:
        s.box(cx - 12, cy - 16, cx + 12, cy + 4, '#5a6eaa').box(cx - 2, cy + 4, cx + 2, cy + 20, '#78787e')
    # 机の上：ノートパソコンと資料
    s.box(120, 128, 146, 138, '#b2b6ba').box(176, 138, 196, 144, '#f6f6f0')
    return s

if __name__ == '__main__':
    out = []
    for name, fn in [('bg_elevator_hall.gif', elevator), ('bg_station.gif', station), ('bg_kitchenette.gif', kitchen), ('bg_meeting_small.gif', small_meeting)]:
        print(name, fn().save(name)); out.append(name)
    sheet(out, OUT + 'sheet_b.png', cols=2, scale=0.5)
