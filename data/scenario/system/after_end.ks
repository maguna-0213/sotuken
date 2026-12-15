;=========================================
; エンディングのあと（どのエンディングからも、最後にここへ来る）
;   最終章（第6章）まで進んで終わったとき … 復習クイズ（挑戦するかは選べる）→ スタッフロール → タイトル
;   途中の章で終わったとき             … そのまま スタッフロール → タイトル
;
; 最終章かどうかは、章の始めに入る f.tr_chapter（'第6章' など）で見る
;=========================================
*start
[cm]
[clearfix]
;エンディングの文字などが残らないように、上のレイヤーを全部消す
[freeimage layer="2"]
[call storage="system/hud.ks" target="*hide"]
[hidemenubutton]
[layopt layer="message0" visible="false"]
[if exp="f.tr_chapter === '第6章'"]
[jump storage="system/review.ks" target="*offer"]
[else]
[jump storage="system/staffroll.ks"]
[endif]
