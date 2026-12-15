;=========================================
; 給料日（[call] で呼ぶ）
; 黒い画面に日付と「給料日」を出して、所持金を増やす。クリックで次へ。
; 増えるのは「自由に使えるお金」（家賃や生活費を引いたあと）。
;
; 使う変数
;   f.pay_date   … 日付（例：'4月25日'）
;   f.pay_amount … 増える金額（無ければ 50,000円）
;   f.money      … 所持金
;
; 呼び方
;   [eval exp="f.pay_date = '4月25日'"]
;   [call storage="system/payday.ks"]
;=========================================
*start
[cm]
[call storage="system/hud.ks" target="*hide"]
[hidemenubutton]
[layopt layer="message0" visible="false"]
[bg storage="bg_black.png" time="600"]
[layopt layer="2" visible="true"]
[iscript]
f.pay_amount = f.pay_amount || 50000;
f.money += f.pay_amount;
f.pay_text1 = '～ ' + f.pay_date + ' ～';
f.pay_text2 = '給料日！　＋' + f.pay_amount.toLocaleString() + '円';
f.pay_text3 = '（家賃や生活費を払って、自由に使えるお金）　所持金：' + f.money.toLocaleString() + '円';
[endscript]
[ptext layer="2" name="tr_text" x="0" y="230" width="1280" align="center" size="30" color="0xbbbbbb" text="&f.pay_text1"]
[wait time="500"]
[playse storage="se_chime_pinpon.mp3"]
[ptext layer="2" name="tr_text" x="0" y="300" width="1280" align="center" size="52" bold="true" color="0xffe9a8" text="&f.pay_text2"]
[wait time="500"]
[ptext layer="2" name="tr_text" x="0" y="400" width="1280" align="center" size="24" color="0xe2c48a" text="&f.pay_text3"]
[l]
[free layer="2" name="tr_text" time="400"]
[layopt layer="message0" visible="true"]
@showmenubutton
[return]
