;=========================================
; 画面右上の「今の状況」（日付・時刻・いま何をしているか・今日のチケット）（[call] で呼ぶ）
; 会話の流れは止めない。場面が変わるたびに呼んで、表示を書きかえる。
;
; 使う変数
;   f.hud_date   … 日付（transition.ks の *day / *chapter で f.tr_date が入る）
;   f.hud_time   … 時刻（例：'9:00'）
;   f.hud_place  … いま何をしているか（例：'出社' '朝会' '業務中' '昼休み' '日報' '退社'）
;   f.tk_done / f.tk_total … 今日のチケット（片付けた数 / 全部の数）。f.tk_total が 0 なら出さない
;   f.tk_now     … いま対応中のチケット（ticket.ks が入れる。空なら出さない）
;
; 呼び方
;   [eval exp="f.hud_time = '9:00'; f.hud_place = '朝会'"]
;   [call storage="system/hud.ks"]
;
;   消すとき（章・日の切りかえ、自宅など）
;   [call storage="system/hud.ks" target="*hide"]
;=========================================
*start
[layopt layer="2" visible="true"]
[free layer="2" name="hud"]
[iscript]
var html = "<span class='hud_date'>" + (f.hud_date || "") + "</span>" +
           "<span class='hud_time'>" + (f.hud_time || "") + "</span>" +
           "<span class='hud_place'>" + (f.hud_place || "") + "</span>";
if (f.tk_total > 0) html += "<span class='hud_tk'>お仕事 " + f.tk_done + " / " + f.tk_total + "</span>";
//対応中のお仕事は、長いと2行になるので、20文字で切る
if (f.tk_now) html += "<span class='hud_now'>対応中：" + (f.tk_now.length > 20 ? f.tk_now.slice(0, 20) + "…" : f.tk_now) + "</span>";
f.hud_html = html;
[endscript]
[ptext layer="2" name="hud" x="840" y="10" width="430" align="right" size="18" color="0xfdf6e3" text="&f.hud_html"]
[return]

*hide
[free layer="2" name="hud"]
[free layer="2" name="ticket_card"]
[return]
