;=========================================
; 章・日が変わるときの演出（[call] で呼ぶ）
; 文章も枠も消して、黒い画面の真ん中に文字を出す。クリックで次へ。
;
; 呼び方（先に f.tr_〜 に文字を入れておく）
;   [eval exp="f.tr_chapter = '第1章'; f.tr_title = '自動ドアは、新人を選ぶ'; f.tr_date = '4月1日'"]
;   [call storage="system/transition.ks" target="*chapter"]
;   時間がとぶ章は、f.tr_skip も入れる（例：f.tr_skip = '～ 4か月後 ～'）
;
;   [eval exp="f.tr_date = '4月2日'"]
;   [call storage="system/transition.ks" target="*day"]
;
;   章の終わり（f.tr_next に、次の章の名前を入れる）
;   [eval exp="f.tr_chapter = '第1章'; f.tr_next = '第2章「AIは、100%を語る」'"]
;   [call storage="system/transition.ks" target="*chapter_end"]
;
; *chapter と *day では、新しい1日の準備もする（右上の表示の日付・今日のチケット・日報用の「朝の時点の数」）
;=========================================

*chapter
[cm]
[call storage="system/hud.ks" target="*hide"]
[call storage="system/transition.ks" target="*new_day"]
[hidemenubutton]
[layopt layer="message0" visible="false"]
[fadeoutbgm time="800"]
[bg storage="bg_black.png" time="800"]
[layopt layer="2" visible="true"]
;時間がとんだときは、先に「～4か月後～」などを出す（f.tr_skip。出したら空にする）
[if exp="f.tr_skip"]
[ptext layer="2" name="tr_text tr_skip" x="0" y="320" width="1280" align="center" size="36" color="0xbbbbbb" text="&f.tr_skip"]
[wait time="1200"]
[free layer="2" name="tr_skip" time="400"]
[eval exp="f.tr_skip = ''"]
[endif]
[playse storage="se_pikon.mp3"]
[ptext layer="2" name="tr_text" x="0" y="220" width="1280" align="center" size="30" color="0xe2c48a" text="&f.tr_chapter"]
[wait time="400"]
[ptext layer="2" name="tr_text" x="0" y="290" width="1280" align="center" size="56" bold="true" color="0xffffff" text="&f.tr_title"]
[wait time="400"]
[ptext layer="2" name="tr_text" x="0" y="420" width="1280" align="center" size="28" color="0xbbbbbb" text="&'～ ' + f.tr_date + ' ～'"]
[wait time="600"]
[l]
@jump target="*finish"

*chapter_end
[cm]
[call storage="system/hud.ks" target="*hide"]
[hidemenubutton]
[layopt layer="message0" visible="false"]
[fadeoutbgm time="1200"]
[bg storage="bg_black.png" time="1000"]
[layopt layer="2" visible="true"]
[playse storage="se_pikon.mp3"]
[ptext layer="2" name="tr_text" x="0" y="270" width="1280" align="center" size="52" bold="true" color="0xffffff" text="&f.tr_chapter + '　おわり'"]
[wait time="600"]
[ptext layer="2" name="tr_text" x="0" y="400" width="1280" align="center" size="26" color="0xe2c48a" text="&'次は　' + f.tr_next"]
[wait time="600"]
[l]
@jump target="*finish"

*day
[cm]
;今日のお仕事（ミニゲーム）の数を、0 に戻す（日報に出す。system/task.ks）
[eval exp="f.task_day_n = 0; f.task_day_clean = 0"]
[call storage="system/hud.ks" target="*hide"]
[call storage="system/transition.ks" target="*new_day"]
[hidemenubutton]
[layopt layer="message0" visible="false"]
[fadeoutbgm time="600"]
[bg storage="bg_black.png" time="600"]
[layopt layer="2" visible="true"]
;時間がとんだときは、先に「～数週間後～」などを出す（f.tr_skip。出したら空にする）
[if exp="f.tr_skip"]
[ptext layer="2" name="tr_text tr_skip" x="0" y="320" width="1280" align="center" size="36" color="0xbbbbbb" text="&f.tr_skip"]
[wait time="1200"]
[free layer="2" name="tr_skip" time="400"]
[eval exp="f.tr_skip = ''"]
[endif]
[playse storage="se_piko.mp3"]
[ptext layer="2" name="tr_text" x="0" y="320" width="1280" align="center" size="44" color="0xffffff" text="&'～ ' + f.tr_date + ' ～'"]
[wait time="700"]
[l]

*finish
[free layer="2" name="tr_text" time="400"]
;前の場面の名前（「おまえ」など）が、空のメッセージ欄に残って見えないように、名前を消しておく
#
[layopt layer="message0" visible="true"]
@showmenubutton
[return]


;新しい1日の準備（*chapter と *day から呼ぶ）
*new_day
[iscript]
f.hud_date = f.tr_date; f.hud_time = ""; f.hud_place = "";
f.tk_done = 0; f.tk_total = 0; f.tk_now = "";
f.day_q0 = f.term_q || 0; f.day_ok0 = f.term_ok || 0; f.day_terms0 = Object.keys(f.terms || {});
[endscript]
[return]
