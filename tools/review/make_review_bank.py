# -*- coding: utf-8 -*-
"""
復習クイズ（エンディングのあと）の問題集を、本編のシナリオから作る。

  使い方（sotuken のフォルダで）:
    python3 tools/review/make_review_bank.py data/scenario

  本編（ch1_3/ ch4_6/）の「【Q番号】」の問題を全部読んで、
  data/scenario/system/review_bank.ks に書き出す。本編の問題を直したり増やしたりしたら、もう一度これを動かす。

  読み取るもの
    問題文 … 【Qn】のうしろ（【Qn】[r] のときは、次の行）。[r] は <br>（改行）にする
    選択肢 … そのすぐ下の [glink] の text。target が「…_ok」のものが正解
    用語   … まちがえたときの f.wrong_today.push('用語')（復習クイズは、そのプレイで覚えた用語の問題だけを出す）
    解説   … 正解のところの「【解説】」（ない問題は、復習クイズで用語図鑑の説明を出す）
  入れない問題
    ・正解がない問題（どれを選んでも同じ所へ進むイベントの問題）
    ・その場面を見ていないと答えられない問題（問題の上の「;Q番号 …」の説明に、下の SKIP_WORDS の言葉があるもの）
      例：「AIの提案を、どう扱う？」は、直前の会話でAIが何を言ったかが分からないと答えられない
"""
import re, sys, glob, os, json

SKIP_WORDS = ['AI提案の見極め', 'スクリプトの誤りの特定']

root = sys.argv[1] if len(sys.argv) > 1 else 'data/scenario'
bank, skipped = [], []
for path in sorted(glob.glob(os.path.join(root, 'ch*', '*.ks'))):
    L = open(path, encoding='utf-8').read().split('\n')
    rel = os.path.relpath(path, root).replace(os.sep, '/')
    for i, line in enumerate(L):
        m = re.match(r'^【Q(\d+)】(.*)$', line.strip())
        if not m:
            continue
        # 問題文（【Qn】[r] のときは、[glink] の手前まで続く）
        q, j = m.group(2), i + 1
        while j < len(L) and not L[j].startswith('['):
            q += L[j].strip(); j += 1
        # [r]（改行）は <br> にする。【Qn】のすぐうしろの [r] は、いらないので消す
        q = re.sub(r'^\s*\[r\]', '', q.strip())
        q = re.sub(r'\[r\]\s*$', '', q)
        q = q.replace('[r]', '<br>').strip()
        # 選択肢
        ch = []
        while j < len(L) and (L[j].startswith('[glink') or L[j].strip() == ''):
            if L[j].startswith('[glink'):
                t = re.search(r'text="([^"]*)"', L[j]); tg = re.search(r'target="([^"]*)"', L[j])
                ch.append((t.group(1), tg.group(1)))
            j += 1
        ok = [k for k, c in enumerate(ch) if c[1].endswith('_ok')]
        ng = [c[1] for c in ch if not c[1].endswith('_ok')]

        def find_label(lab):
            for k in range(j, min(len(L), j + 300)):
                if L[k].strip() == lab:
                    return k
            return -1
        # 用語（まちがえたときに覚える用語）
        term = None
        if ng:
            k = find_label(ng[0])
            for k2 in range(k, min(len(L), k + 12)) if k >= 0 else []:
                mm = re.search(r"wrong_today\.push\('([^']*)'\)", L[k2])
                if mm:
                    term = mm.group(1); break
        # 解説
        expl = ''
        if ok:
            k = find_label(ch[ok[0]][1])
            for k2 in range(k + 1, min(len(L), k + 15)) if k >= 0 else []:
                if L[k2].startswith('【解説】'):
                    expl = re.sub(r'\[p\]$', '', L[k2][len('【解説】'):].strip()); break
                if L[k2].startswith('@jump') or L[k2].startswith('*'):
                    break
        where = '%s 行%d（Q%s）' % (rel, i + 1, m.group(1))
        # 問題の上の説明（;Q番号 …）
        note = ''
        for k in range(i - 1, max(0, i - 30), -1):
            if re.match(r'^;Q%s\b' % m.group(1), L[k]) or L[k].startswith(';Q%s ' % m.group(1)):
                note = L[k]; break
        if any(w in note for w in SKIP_WORDS):
            skipped.append(where + ' … その場面を見ていないと答えられない'); continue
        if len(ok) != 1 or not term or len(ch) < 2 or not q:
            skipped.append(where + ' … 正解がない・用語か問題文が読み取れない'); continue
        bank.append({'t': term, 'q': q, 'c': [c[0] for c in ch], 'a': ok[0], 'e': expl, 'from': where})

out = os.path.join(root, 'system', 'review_bank.ks')
with open(out, 'w', encoding='utf-8', newline='\n') as f:
    f.write(';=========================================\n')
    f.write('; 復習クイズの問題集（system/review.ks から [call] で読む）\n')
    f.write('; ★ 手で直さない。本編の問題から tools/review/make_review_bank.py で作っている\n')
    f.write(';   t: 用語　q: 問題文　c: 選択肢　a: 正解の番号（0から）　e: 解説（空なら用語図鑑の説明を出す）　from: 本編のどこの問題か\n')
    f.write(';=========================================\n')
    f.write('*start\n[iscript]\ntf.RV_BANK = [\n')
    for k, b in enumerate(bank):
        f.write(json.dumps(b, ensure_ascii=False) + (',\n' if k < len(bank) - 1 else '\n'))
    f.write('];\n[endscript]\n[return]\n')
print('問題', len(bank), '問 / 用語', len(set(b['t'] for b in bank)), '個 →', out)
for s in skipped:
    print('入れなかった問題:', s)
