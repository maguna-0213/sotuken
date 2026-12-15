;=========================================
; 画面の左上に、小さなお知らせを出して、自然に消す（[call] で呼ぶ）
; 会話の流れを止めない（待たずに次へ進む）。
;
; 呼び方（先に f.toast に文字を入れておく）
;   [eval exp="f.t_douki += 1; f.toast = '同期の信頼度が上がった！'"]
;   [call storage="system/toast.ks"]
;
; 見た目と動きは game_ui.css の .toast_box / .toast_item
;   ・新しいお知らせは下に足していく。一度に出すのは2つまで（3つ目が来たら、いちばん古いものをすぐ消す）
;     → 文字どうしが重ならない。選択肢（画面の上のほう。y=100 より下）にもかからない
;   ・選択肢が画面のいちばん上（y=100 より上）まで来る場面では、お知らせを隠す（game_ui/ui_guard.js）
;   ・約2.6秒で消える
;
; ついでに、そのセーブの用語図鑑（f.terms）を、タイトルの用語図鑑（sf.terms。最初からやり直しても消えない）に写す
;=========================================
*start
[iscript]
if (f.terms) sf.terms = Object.assign(sf.terms || {}, f.terms);
var TOAST_MAX = 2, TOAST_LIFE = 2600;
var $box = $('#tyrano_base .toast_box');
if (!$box.length) $box = $('<div class="toast_box"></div>').appendTo('#tyrano_base');
//多すぎるときは、古いものから、すぐ消す（消えかけのものも数に入れる。3つ目の段ができて、選択肢にかからないように）
var $old = $box.children('.toast_item');
for (var i = 0; i <= $old.length - TOAST_MAX; i++) $($old[i]).remove();
var $t = $('<div class="toast_item"></div>').text(f.toast || '').appendTo($box);
setTimeout(function () { $t.addClass('out'); setTimeout(function () { $t.remove(); }, 400); }, TOAST_LIFE);
[endscript]
[return]
