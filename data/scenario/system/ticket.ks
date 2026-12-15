;=========================================
; チケット（仕事の依頼）が届く・片付ける（[call] で呼ぶ）
; 画面では、わかりやすいように「お仕事」と出す（【新しいお仕事】・完了 ✔・右上の「お仕事 1 / 3」）。ITの用語としての「チケット」は、第1章の最初（scene1_1.ks）で教える。
; 会話の流れは止めない。画面の右上（今の状況の下）に、カードが出て消える（動きは game_ui.css の .ticket_card）。右上の表示（hud.ks）も書きかえる。
;
; 届いたとき（先に f.tk_no・f.tk_from・f.tk_title を入れておく）
;   [eval exp="f.tk_no = '#0401'; f.tk_from = '営業部'; f.tk_title = '取引先への案内メール'"]
;   [call storage="system/ticket.ks" target="*in"]
;
; 片付けたとき（いま対応中のチケットを「クローズ」する）
;   [call storage="system/ticket.ks" target="*close"]
;
; 今日は終わらず、明日に持ち越すとき（片付けた数には入らない）
;   [call storage="system/ticket.ks" target="*hold"]
;=========================================
*in
[eval exp="f.tk_now = f.tk_no + '　' + f.tk_title; f.ticket_text = '【新しいお仕事】' + f.tk_no + '　' + f.tk_title + '（依頼：' + f.tk_from + '）'"]
[playse storage="se_piko.mp3"]
[layopt layer="2" visible="true"]
[free layer="2" name="ticket_card"]
[ptext layer="2" name="ticket_card" x="770" y="92" width="500" align="right" size="22" bold="true" color="0xa8e6ff" text="&f.ticket_text"]
[call storage="system/hud.ks"]
[return]

*close
[eval exp="f.tk_done += 1; f.ticket_text = f.tk_no + '　完了 ✔'; f.tk_now = ''"]
[playse storage="se_pikon.mp3"]
[layopt layer="2" visible="true"]
[free layer="2" name="ticket_card"]
[ptext layer="2" name="ticket_card ticket_close" x="770" y="92" width="500" align="right" size="24" bold="true" color="0x9dffb0" text="&f.ticket_text"]
[call storage="system/hud.ks"]
[return]

*hold
[eval exp="f.ticket_text = f.tk_no + '　明日に持ち越し'; f.tk_now = ''"]
[playse storage="se_piko.mp3"]
[layopt layer="2" visible="true"]
[free layer="2" name="ticket_card"]
[ptext layer="2" name="ticket_card ticket_hold" x="770" y="92" width="500" align="right" size="22" bold="true" color="0xffd27a" text="&f.ticket_text"]
[call storage="system/hud.ks"]
[return]
