;=========================================
; 復習クイズ（エンディングのあと。最終章まで進んで終わったときだけ、after_end.ks から来る）
;   物語に出てきた問題から、ランダムに 5問（そのプレイで覚えた用語の問題だけ）。
;   1問ずつ、その場で ○× と解説を出す。最後に結果を出して、スタッフロールへ。
;
; 問題は system/review_bank.ks（本編の問題から tools/review/make_review_bank.py で作る。手で直さない）
; 出す問題の数は、下の RV_COUNT
;=========================================

;---------------------------------------
; 挑戦するか、とばすかを聞く
;---------------------------------------
*offer
[cm]
[clearfix]
[call storage="system/hud.ks" target="*hide"]
[hidemenubutton]
[layopt layer="message0" visible="false"]
[bg storage="bg_black.png" time="300"]
[layopt layer="2" visible="true"]
[free layer="2" name="rv_text"]
;問題集を読んで、出す問題を選ぶ
[call storage="system/review_bank.ks"]
[iscript]
var RV_COUNT = 5;
//そのプレイで覚えた用語の問題だけを、用語ごとにまとめる
var byTerm = {};
tf.RV_BANK.forEach(function (Q) {
  if (f.terms && f.terms[Q.t]) (byTerm[Q.t] = byTerm[Q.t] || []).push(Q);
});
//用語をまぜて、RV_COUNT 個えらぶ（同じ用語の問題は1問まで。用語に問題がいくつかあるときは、どれか1つ）
var shuffle = function (a) { for (var i = a.length - 1; i > 0; i--) { var j = Math.floor(Math.random() * (i + 1)), x = a[i]; a[i] = a[j]; a[j] = x; } return a; };
var terms = shuffle(Object.keys(byTerm)).slice(0, RV_COUNT);
f.rv_list = terms.map(function (t) {
  var list = byTerm[t], Q = list[Math.floor(Math.random() * list.length)];
  //選択肢の並びもまぜる（正解の番号も、いっしょに入れかえる）
  var order = shuffle(Q.c.map(function (c, i) { return i; }));
  return { t: Q.t, q: Q.q, c: order.map(function (i) { return Q.c[i]; }), a: order.indexOf(Q.a), e: Q.e };
});
f.rv_i = 0;
f.rv_ok = [];
tf.rv_lead = '物語に出てきた問題から、' + f.rv_list.length + '問。<br>覚えた用語を、復習してみよう。';
[endscript]
;出せる問題がないときは（ほとんどないが）、そのままスタッフロールへ
[jump target="*roll" cond="f.rv_list.length === 0"]
[ptext layer="2" name="rv_text" x="0" y="170" width="1280" align="center" size="38" bold="true" color="0xe2c48a" text="復習クイズ"]
[ptext layer="2" name="rv_text" x="190" y="260" width="900" align="center" size="24" color="0xfdf6e3" text="&tf.rv_lead"]
[glink  color="black"  storage="system/review.ks"  size="26"  x="260"  width="280"  y="440"  text="挑戦する"  target="*q"  ]
[glink  color="black"  storage="system/review.ks"  size="26"  x="680"  width="280"  y="440"  text="スタッフロールへ"  target="*roll"  ]
[s]

;---------------------------------------
; 1問ずつ出す
;---------------------------------------
*q
[cm]
[free layer="2" name="rv_text"]
[iscript]
var Q = f.rv_list[f.rv_i];
tf.rv_head = '復習クイズ　第' + (f.rv_i + 1) + '問 / ' + f.rv_list.length;
tf.rv_q = Q.q;
tf.rv_c = Q.c.map(function (s, i) { return ['A', 'B', 'C', 'D'][i] + '．' + s; });
tf.rv_n = Q.c.length;
//長い問題・長い選択肢は、文字を小さくする。問題文の長さから、選択肢を置く高さを決める
tf.rv_qsize = Q.q.length > 110 ? 20 : 26;
//a〜d のように改行がある問題・長い問題は、左そろえにする（読みやすいように）
tf.rv_qalign = (Q.q.indexOf('<br>') >= 0 || Q.q.length > 110) ? 'left' : 'center';
var perLine = Math.floor(1000 / tf.rv_qsize);
var lines = Q.q.split('<br>').reduce(function (n, s) { return n + Math.max(1, Math.ceil(s.length / perLine)); }, 0);
tf.rv_csize = Q.c.some(function (s) { return s.length > 40; }) ? 20 : 24;
var cLines = Q.c.map(function (s) { return Math.max(1, Math.ceil((s.length + 2) * tf.rv_csize / 1000)); });
var y = 100 + lines * tf.rv_qsize * 1.6 + 40;
tf.rv_y = cLines.map(function (n) { var at = Math.round(y); y += n * tf.rv_csize * 1.5 + 44; return at; });
[endscript]
[ptext layer="2" name="rv_text" x="0" y="40" width="1280" align="center" size="24" color="0x9aa4c0" text="&tf.rv_head"]
[ptext layer="2" name="rv_text" x="140" y="100" width="1000" align="&tf.rv_qalign" size="&tf.rv_qsize" bold="true" color="0xfdf6e3" text="&tf.rv_q"]
[glink  color="black"  storage="system/review.ks"  size="&tf.rv_csize"  x="68"  width="1040"  y="&tf.rv_y[0]"  text="&tf.rv_c[0]"  target="*pick"  exp="tf.rv_pick = 0"  ]
[glink  color="black"  storage="system/review.ks"  size="&tf.rv_csize"  x="68"  width="1040"  y="&tf.rv_y[1]"  text="&tf.rv_c[1]"  target="*pick"  exp="tf.rv_pick = 1"  ]
[glink  color="black"  storage="system/review.ks"  size="&tf.rv_csize"  x="68"  width="1040"  y="&tf.rv_y[2]"  text="&tf.rv_c[2]"  target="*pick"  exp="tf.rv_pick = 2"  cond="tf.rv_n > 2"  ]
[glink  color="black"  storage="system/review.ks"  size="&tf.rv_csize"  x="68"  width="1040"  y="&tf.rv_y[3]"  text="&tf.rv_c[3]"  target="*pick"  exp="tf.rv_pick = 3"  cond="tf.rv_n > 3"  ]
[s]

;---------------------------------------
; 答えたら、その場で ○× と解説
;---------------------------------------
*pick
[cm]
[free layer="2" name="rv_text"]
[iscript]
var Q = f.rv_list[f.rv_i], ok = tf.rv_pick === Q.a;
f.rv_ok.push(ok);
tf.rv_mark = ok ? '<span style="color:#7aff9a">○　正解！</span>' : '<span style="color:#ff7a8a">×　不正解…</span>';
tf.rv_ans = '正解：' + Q.c[Q.a];
//解説（本編の【解説】。ないときは、用語図鑑の説明）
tf.rv_expl = Q.e ? Q.e : '【' + Q.t + '】' + (f.terms[Q.t] || '');
tf.rv_last = f.rv_i + 1 >= f.rv_list.length;
[endscript]
[if exp="f.rv_ok[f.rv_ok.length - 1]"]
[playse storage="se_correct.mp3"]
[else]
[playse storage="se_wrong.mp3"]
[endif]
[ptext layer="2" name="rv_text" x="0" y="90" width="1280" align="center" size="40" bold="true" color="0xfdf6e3" text="&tf.rv_mark"]
[ptext layer="2" name="rv_text" x="140" y="190" width="1000" align="center" size="24" color="0xe2c48a" text="&tf.rv_ans"]
[ptext layer="2" name="rv_text" x="190" y="290" width="900" size="22" color="0xfdf6e3" text="&tf.rv_expl"]
[glink  color="black"  storage="system/review.ks"  size="26"  x="490"  width="300"  y="600"  text="つぎへ"  target="*next"  cond="!tf.rv_last"  ]
[glink  color="black"  storage="system/review.ks"  size="26"  x="490"  width="300"  y="600"  text="結果を見る"  target="*result"  cond="tf.rv_last"  ]
[s]

*next
[eval exp="f.rv_i += 1"]
@jump target="*q"

;---------------------------------------
; 結果
;---------------------------------------
*result
[cm]
[free layer="2" name="rv_text"]
[iscript]
var n = f.rv_list.length, score = f.rv_ok.filter(function (x) { return x; }).length;
tf.rv_score = n + '問中　' + score + '問　正解！';
tf.rv_rows = f.rv_list.map(function (Q, i) {
  return (f.rv_ok[i] ? '<span style="color:#7aff9a">○</span>' : '<span style="color:#ff7a8a">×</span>') + '　' + Q.t;
}).join('<br>');
//覚えた用語・見たエンディング（全部の用語の数 115 は、system/zukan.ks と同じ）
var ends = 0; for (var k = 1; k <= 10; k++) if (sf['end' + k]) ends++;
tf.rv_foot = '覚えた用語　' + Object.keys(f.terms || {}).length + ' / 115　　　見たエンディング　' + ends + ' / 10';
[endscript]
[ptext layer="2" name="rv_text" x="0" y="50" width="1280" align="center" size="36" bold="true" color="0xe2c48a" text="復習クイズの結果"]
[ptext layer="2" name="rv_text" x="0" y="120" width="1280" align="center" size="30" color="0xfdf6e3" text="&tf.rv_score"]
[ptext layer="2" name="rv_text" x="440" y="200" width="600" size="24" color="0xfdf6e3" text="&tf.rv_rows"]
[ptext layer="2" name="rv_text" x="0" y="480" width="1280" align="center" size="22" color="0xe2c48a" text="&tf.rv_foot"]
[glink  color="black"  storage="system/review.ks"  size="24"  x="470"  width="340"  y="600"  text="スタッフロールへ"  target="*roll"  ]
[s]

*roll
[cm]
[free layer="2" name="rv_text"]
@jump storage="system/staffroll.ks"
