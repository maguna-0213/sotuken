# -*- coding: utf-8 -*-
"""
【開発用】開発メニューの「用語図鑑を全部うめる」で使う、全部の用語の一覧を作る。
  使い方（sotuken のフォルダで）: python3 tools/dev/make_all_terms.py data/scenario
  本編（ch1_3/ ch4_6/）の f.terms['用語'] = '説明' を全部読んで、data/scenario/dev/all_terms.ks に書き出す。
  本番では、dev フォルダごと消すので、これもいらなくなる。
"""
import re, sys, glob, os, json
root = sys.argv[1] if len(sys.argv) > 1 else 'data/scenario'
terms = {}
for path in sorted(glob.glob(os.path.join(root, 'ch*', '*.ks'))):
    for m in re.finditer(r"f\.terms\['([^']+)'\] = '([^']*)'", open(path, encoding='utf-8').read()):
        terms.setdefault(m.group(1), m.group(2))
out = os.path.join(root, 'dev', 'all_terms.ks')
with open(out, 'w', encoding='utf-8', newline='\n') as f:
    f.write(';=========================================\n')
    f.write('; 【開発用】全部の用語（dev/menu.ks から [call] で読む）。tools/dev/make_all_terms.py で作る。手で直さない\n')
    f.write(';=========================================\n*start\n[iscript]\ntf.DEV_ALL_TERMS = {\n')
    items = list(terms.items())
    for k, (a, b) in enumerate(items):
        f.write(json.dumps(a, ensure_ascii=False) + ': ' + json.dumps(b, ensure_ascii=False) + (',\n' if k < len(items) - 1 else '\n'))
    f.write('};\n[endscript]\n[return]\n')
print(len(terms), '個 →', out)
