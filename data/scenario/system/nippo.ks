;=========================================
; 日報（1日の終わりに、今日やったことをまとめる）（[call] で呼ぶ）
; 今日の問題の正解数・片付けたチケット・タスクのミスなしの数・覚えた用語・まちがえた用語を、パネルに出す。
; 「提出する」を押すと閉じて、呼んだ場所に戻る。
;
; 今日の数は、transition.ks の *day / *chapter で取っておいた「朝の時点の数」との差で出す
;   f.day_q0 / f.day_ok0 … 朝の時点の f.term_q / f.term_ok
;   f.day_terms0         … 朝の時点で、用語図鑑にあった用語のリスト
; 呼んだあとは f.day_rate（今日の正解率 0〜1）が使える（先輩のひと言を変えるなど）
;
; 呼び方
;   [call storage="system/nippo.ks"]
;=========================================
*start
[cm]
[layopt layer="message0" visible="false"]
[playse storage="se_typewriter_key.mp3"]
[iscript]
var q = f.term_q - (f.day_q0 || 0), ok = f.term_ok - (f.day_ok0 || 0);
f.day_rate = q > 0 ? ok / q : 1;
var before = f.day_terms0 || [];
var learned = Object.keys(f.terms).filter(function (k) { return before.indexOf(k) === -1; });
var wrong = f.wrong_today.filter(function (w, i, a) { return a.indexOf(w) === i; });
var lines = [];
lines.push("<span class='nippo_title'>日報　" + (f.hud_date || "") + "</span>");
lines.push("■ 片付けたお仕事：" + f.tk_done + " 件");
//今日のタスク（手を動かすミニゲーム）。1回もなかった日は出さない（system/task.ks）
if (f.task_day_n > 0) lines.push("■ タスク：" + f.task_day_n + " 回中 " + (f.task_day_clean || 0) + " 回 ミスなし");
lines.push("■ 業務での判断：" + ok + " / " + q + " 問 正解");
lines.push("■ 今日覚えた用語：" + (learned.length ? learned.join("、") : "なし"));
lines.push("■ 明日までに見直す用語：" + (wrong.length ? wrong.join("、") : "なし（全部できた！）"));
f.nippo_html = lines.join("<br>");
[endscript]
[layopt layer="2" visible="true"]
[free layer="2" name="panel"]
[ptext layer="2" name="panel nippo" x="190" y="90" width="900" size="24" color="0xfdf6e3" text="&f.nippo_html"]
;「提出する」ボタンは、パネルの下に置く（覚えた用語・見直す用語が多い日は、パネルが下にのびるため）
[glink  color="black"  storage="system/nippo.ks"  size="24"  x="490"  width="300"  y="610"  text="日報を提出する"  target="*submit"  ]
[s]

*submit
[cm]
[free layer="2" name="panel"]
[playse storage="se_pikon.mp3"]
[layopt layer="message0" visible="true"]
[return]
