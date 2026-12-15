;=========================================
; 【開発用】開発メニュー（本番では、この dev フォルダごと消す）
;   タイトルの左上の「開発メニュー」から来る。確かめたい場面へ、すぐ飛べる。
;
;   ・章・日をえらぶ         … 章と、その章の何日目かを選んで始める（信頼度などは、章セレクトと同じ値を入れる）
;   ・エンディングの手前へ   … それぞれのエンディングが決まる少し前へ（変数も、そのエンディングになるように入れる）
;                              赤い選択肢（キー選択肢）のエンディングは、手前のラベルへ飛んでから、選択肢が出るまで早送りする
;                              最終面談のエンディング（END1・2・4・6）は、面談の始まりへ飛ぶ
;   ・パチスロ               … 所持金を入れて、店へ。帰るときは、このメニューに戻る（system/slot.ks の「開発用」の行）
;   ・お仕事のミニゲーム     … 種類を選んで、すぐ遊ぶ
;   ・エンディングのあと     … 復習クイズ → スタッフロール
;   ・記録の操作             … 用語図鑑・エンディング一覧・章セレクトの記録を、まとめて入れる／消す
;
; 本編のファイルは、ここからは変えない（ジャンプするだけ）。
;=========================================
*start
[cm]
[clearfix]
;前の場面の絵・文字（章の名前・自宅のボタンなど）が残らないように、レイヤーを全部消す
[freeimage layer="0"]
[freeimage layer="1"]
[freeimage layer="2"]
[free_layermode time="10" wait="true"]
[iscript]
$('.home_spot, #staffroll').remove();
[endscript]
[hidemenubutton]
[layopt layer="message0" visible="false"]
[call storage="system/hud.ks" target="*hide"]
[stopbgm]
[bg storage="bg_black.png" time="200"]
[layopt layer="2" visible="true"]
[free layer="2" name="dev_text"]
[eval exp="f.dev_return = false"]
;早送り（スキップ）を止める見張り。赤い選択肢が出たか、エンディングのファイルに入ったら止める
[iscript]
if (!window.__devSkipWatch) {
  window.__devSkipWatch = true;
  setInterval(function () {
    if (!window.__devSkipOn) return;
    var k = TYRANO.kag, sc = k.stat.current_scenario || '';
    var key = document.querySelector('.glink_button.red, .glink_button.key_btn');
    if (key || sc.indexOf('ending/') === 0) { window.__devSkipOn = false; k.setSkip(false); }
  }, 100);
}
window.__devSkipOn = false;
if (TYRANO.kag.stat.is_skip) TYRANO.kag.setSkip(false);
[endscript]

*main
[cm]
[layopt layer="message0" visible="false"]
[free layer="2" name="dev_text"]
[ptext layer="2" name="dev_text" x="0" y="24" width="1280" align="center" size="32" bold="true" color="0xff9a7a" text="開発メニュー（本番では消す）"]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="90"   text="章・日をえらんで始める"  target="*chapters"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="152"  text="エンディングの手前へ"  target="*endings"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="214"  text="パチスロ"  target="*slot"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="276"  text="お仕事のミニゲーム"  target="*tasks"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="338"  text="エンディングのあと（復習クイズ → スタッフロール）"  target="*after_end"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="400"  text="スタッフロールだけ"  target="*staffroll"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="462"  text="記録の操作（図鑑・エンディング一覧・章セレクト）"  target="*records"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="560"  text="タイトルにもどる"  target="*to_title"  ]
[s]

*to_title
[cm]
[free layer="2" name="dev_text"]
@jump storage="title.ks"

;---------------------------------------
; 章・日をえらんで始める
;   章をえらぶ → その章の4日から、1日をえらぶ
;   1日目 … 章セレクトの *go を使う（章セレクトから始めたときと、まったく同じ）
;   2〜4日目 … 章セレクトと同じ変数を入れてから、その日のファイルへ飛ぶ（*go_day）
;   ★ … その日に、赤い選択肢（キー選択肢）がある
;---------------------------------------
*chapters
[cm]
[layopt layer="message0" visible="false"]
[free layer="2" name="dev_text"]
[ptext layer="2" name="dev_text" x="0" y="24" width="1280" align="center" size="30" bold="true" color="0xff9a7a" text="章をえらぶ"]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="90"  text="第1章　自動ドアは、新人を選ぶ"  target="*days"  exp="f.sel_ch = 1"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="152"  text="第2章　AIは、100%を語る"  target="*days"  exp="f.sel_ch = 2"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="214"  text="第3章　バカ野郎は、一度だけ"  target="*days"  exp="f.sel_ch = 3"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="276"  text="第4章　午前3時の、監視者たち"  target="*days"  exp="f.sel_ch = 4"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="338"  text="第5章　全財産ビンゴの夜"  target="*days"  exp="f.sel_ch = 5"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="400"  text="第6章　サーバが落ちても、俺たちは落ちない"  target="*days"  exp="f.sel_ch = 6"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="560"  text="もどる"  target="*main"  ]
[s]

;えらんだ章の、4日を出す
*days
[cm]
[layopt layer="message0" visible="false"]
[free layer="2" name="dev_text"]
[if exp="f.sel_ch == 1"]
[ptext layer="2" name="dev_text" x="0" y="24" width="1280" align="center" size="30" bold="true" color="0xff9a7a" text="第1章　自動ドアは、新人を選ぶ"]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="110"  text="1日目　4月1日　入社初日（★自動ドア）"  target="*go_day"  exp="f.sel_day = 1"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="190"  text="2日目　4月2日　営業の初登場・PCのしくみ"  target="*go_day"  exp="f.sel_day = 2"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="270"  text="3日目　4月3日　Linuxデビュー"  target="*go_day"  exp="f.sel_day = 3"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="350"  text="4日目　4月4日　1週目の総仕上げ（★自動ドア）"  target="*go_day"  exp="f.sel_day = 4"  ]
[endif]
[if exp="f.sel_ch == 2"]
[ptext layer="2" name="dev_text" x="0" y="24" width="1280" align="center" size="30" bold="true" color="0xff9a7a" text="第2章　AIは、100%を語る"]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="110"  text="1日目　5月11日　ネットワーク"  target="*go_day"  exp="f.sel_day = 1"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="190"  text="2日目　5月12日　データベース・はじめての監視当番"  target="*go_day"  exp="f.sel_day = 2"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="270"  text="3日目　5月13日　あやしい添付ファイル・AIの初登場"  target="*go_day"  exp="f.sel_day = 3"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="350"  text="4日目　5月14日　報連相・第2章の総復習（給料日）"  target="*go_day"  exp="f.sel_day = 4"  ]
[endif]
[if exp="f.sel_ch == 3"]
[ptext layer="2" name="dev_text" x="0" y="24" width="1280" align="center" size="30" bold="true" color="0xff9a7a" text="第3章　バカ野郎は、一度だけ"]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="110"  text="1日目　7月6日　SLA・稼働率・お詫び"  target="*go_day"  exp="f.sel_day = 1"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="190"  text="2日目　7月7日　障害（★再起動）"  target="*go_day"  exp="f.sel_day = 2"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="270"  text="3日目　7月8日　退職者のアカウント・振り返り"  target="*go_day"  exp="f.sel_day = 3"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="350"  text="4日目　7月9日　サービス管理の復習"  target="*go_day"  exp="f.sel_day = 4"  ]
[endif]
[if exp="f.sel_ch == 4"]
[ptext layer="2" name="dev_text" x="0" y="24" width="1280" align="center" size="30" bold="true" color="0xff9a7a" text="第4章　午前3時の、監視者たち"]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="110"  text="1日目　9月7日　ログイン失敗の嵐・オンコール"  target="*go_day"  exp="f.sel_day = 1"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="190"  text="2日目　9月8日　脆弱性・DoS・夜の当番（★UFO）"  target="*go_day"  exp="f.sel_day = 2"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="270"  text="3日目　9月9日　パッチの当て忘れ（★）"  target="*go_day"  exp="f.sel_day = 3"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="350"  text="4日目　9月10日　第4章の総復習（給料日）"  target="*go_day"  exp="f.sel_day = 4"  ]
[endif]
[if exp="f.sel_ch == 5"]
[ptext layer="2" name="dev_text" x="0" y="24" width="1280" align="center" size="30" bold="true" color="0xff9a7a" text="第5章　全財産ビンゴの夜"]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="110"  text="1日目　11月9日　予算資料・BCP"  target="*go_day"  exp="f.sel_day = 1"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="190"  text="2日目　11月10日　自動化・AIのスクリプト"  target="*go_day"  exp="f.sel_day = 2"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="270"  text="3日目　11月11日　バックアップ・暗号化"  target="*go_day"  exp="f.sel_day = 3"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="350"  text="4日目　12月28日　忘年会（★ビンゴ）"  target="*go_day"  exp="f.sel_day = 4"  ]
[endif]
[if exp="f.sel_ch == 6"]
[ptext layer="2" name="dev_text" x="0" y="24" width="1280" align="center" size="30" bold="true" color="0xff9a7a" text="第6章　サーバが落ちても、俺たちは落ちない"]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="110"  text="1日目　1月13日　新年の総点検"  target="*go_day"  exp="f.sel_day = 1"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="190"  text="2日目　1月14日　大規模障害（★管理者権限）"  target="*go_day"  exp="f.sel_day = 2"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="270"  text="3日目　1月15日　復旧と、お詫び"  target="*go_day"  exp="f.sel_day = 3"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="240"  width="800"  y="350"  text="4日目　3月27日　最終問題・評価面談（★）"  target="*go_day"  exp="f.sel_day = 4"  ]
[endif]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="560"  text="もどる"  target="*chapters"  ]
[s]

*go_day
[cm]
[free layer="2" name="dev_text"]
;1日目は、章セレクトの *go へ（章セレクトから始めたときと同じ）
[if exp="f.sel_day == 1"]
@jump storage="system/chapter_select.ks" target="*go"
[endif]
;2〜4日目：章セレクトの *go と同じ値を入れる（信頼度は、その章の始まりの値）
[iscript]
var n = f.sel_ch, d = f.sel_day;
var trust = (n - 1) * 2;
f.t_senpai = trust; f.t_leader = trust; f.t_eigyo = trust; f.t_douki = trust; f.shacho = 0;
f.term_q = 0; f.term_ok = 0; f.correct_am = 0; f.ai_ok = 0; f.confess = 0; f.arrogant = 0;
f.money = 70000; f.slot_count = 0; f.slot_total = 0; f.study = 0; f.terms = {}; f.wrong_today = [];
f.task_count = 0; f.task_fast = 0; f.task_clean = 0; f.task_clean_type = {}; f.task_type_n = {}; f.tc = {};
//知り合いかどうか：第1章だけは、1日目に3人と、2日目に営業と知り合う。3日目からは全員
f.met_senpai = true; f.met_leader = true; f.met_douki = true;
f.met_eigyo = !(n === 1 && d === 2);
//その日のファイル（第1〜3章は ch1_3、第4〜6章は ch4_6 フォルダ）
f.sel_storage = (n <= 3 ? "ch1_3" : "ch4_6") + "/scene" + n + "_" + d + ".ks";
[endscript]
[jump storage="&f.sel_storage"]

;---------------------------------------
; エンディングの手前へ
;---------------------------------------
*endings
[cm]
[layopt layer="message0" visible="false"]
[free layer="2" name="dev_text"]
[ptext layer="2" name="dev_text" x="0" y="20" width="1280" align="center" size="30" bold="true" color="0xff9a7a" text="エンディングの手前へ"]
[ptext layer="2" name="dev_text" x="0" y="64" width="1280" align="center" size="18" color="0x9aa4c0" text="赤い選択肢は、下の選択肢を選ぶとそのエンディングへ（信頼度は10未満にしてあるので、止められない）"]
[glink  color="black"  storage="dev/menu.ks"  size="20"  x="60"   width="480"  y="110"  text="END1 TRUE（最終面談へ）"  target="*go_end"  exp="tf.dev_pick = 1"  ]
[glink  color="black"  storage="dev/menu.ks"  size="20"  x="680"  width="480"  y="110"  text="END2 先輩とゴールイン（最終面談へ）"  target="*go_end"  exp="tf.dev_pick = 2"  ]
[glink  color="black"  storage="dev/menu.ks"  size="20"  x="60"   width="480"  y="180"  text="END3 会社、爆発（再起動の選択肢）"  target="*go_end"  exp="tf.dev_pick = 3"  ]
[glink  color="black"  storage="dev/menu.ks"  size="20"  x="680"  width="480"  y="180"  text="END4 ひとりぼっち（最終面談へ）"  target="*go_end"  exp="tf.dev_pick = 4"  ]
[glink  color="black"  storage="dev/menu.ks"  size="20"  x="60"   width="480"  y="250"  text="END5 世界の終わり（権限の選択肢）"  target="*go_end"  exp="tf.dev_pick = 5"  ]
[glink  color="black"  storage="dev/menu.ks"  size="20"  x="680"  width="480"  y="250"  text="END6 隕石（点数不足で最終面談へ）"  target="*go_end"  exp="tf.dev_pick = 6"  ]
[glink  color="black"  storage="dev/menu.ks"  size="20"  x="60"   width="480"  y="320"  text="END7 宇宙一遠い夜勤（UFOの選択肢）"  target="*go_end"  exp="tf.dev_pick = 7"  ]
[glink  color="black"  storage="dev/menu.ks"  size="20"  x="680"  width="480"  y="320"  text="END8 自動ドア（自動ドアの選択肢）"  target="*go_end"  exp="tf.dev_pick = 8"  ]
[glink  color="black"  storage="dev/menu.ks"  size="20"  x="60"   width="480"  y="390"  text="END9 レッドカード（責める選択肢）"  target="*go_end"  exp="tf.dev_pick = 9"  ]
[glink  color="black"  storage="dev/menu.ks"  size="20"  x="680"  width="480"  y="390"  text="END10 オールイン（ビンゴの選択肢）"  target="*go_end"  exp="tf.dev_pick = 10"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="560"  text="もどる"  target="*main"  ]
[s]

*go_end
[cm]
[free layer="2" name="dev_text"]
[call storage="dev/all_terms.ks"]
[iscript]
//その章を始めたときと同じ変数（章セレクトと同じ）＋ エンディングごとの変数
function base(ch, trust) {
  f.t_senpai = trust; f.t_leader = trust; f.t_eigyo = trust; f.t_douki = trust; f.shacho = 0;
  f.term_q = 0; f.term_ok = 0; f.correct_am = 0; f.ai_ok = 0; f.confess = 0; f.arrogant = 0;
  f.money = 70000; f.slot_count = 0; f.slot_total = 0; f.study = 0; f.terms = {}; f.wrong_today = [];
  f.task_count = 0; f.task_fast = 0; f.task_clean = 0; f.task_clean_type = {}; f.task_type_n = {}; f.tc = {};
  f.met_senpai = true; f.met_leader = true; f.met_eigyo = true; f.met_douki = true;
  f.tr_chapter = '第' + ch + '章'; f.tr_skip = '';
  f.tk_done = 0; f.tk_total = 0; f.tk_now = ''; f.hud_date = ''; f.hud_time = ''; f.hud_place = '';
  f.day_q0 = 0; f.day_ok0 = 0; f.day_terms0 = [];
}
//章のはじめから、その場面までに覚えているはずの用語（ここでは、全部入れておく。復習クイズの確認用）
function allTerms() { f.terms = Object.assign({}, tf.DEV_ALL_TERMS); }
//最終面談（6-4）の前。点数は 30問中25問、信頼度はみんな10
function finalDay() {
  base(6, 10); allTerms(); f.term_q = 30; f.term_ok = 25;
  f.hud_date = '3月27日'; f.hud_time = '17:00'; f.hud_place = '退社'; f.tk_total = 2; f.tk_done = 2;
}
var E = {
  1: function () { finalDay(); return { s: 'ch4_6/scene6_4.ks', t: '*c2_end', bg: 'bg_office_evening.gif', bgm: 'bgm_daily.mp3' }; },
  2: function () { finalDay(); f.confess = 1; f.t_senpai = 14; return { s: 'ch4_6/scene6_4.ks', t: '*c2_end', bg: 'bg_office_evening.gif', bgm: 'bgm_daily.mp3' }; },
  3: function () { base(3, 4); f.hud_date = '7月7日'; f.hud_time = '9:30'; f.hud_place = '業務中'; f.tk_total = 1; f.tk_now = '#0713　ディスク使用率が、じわじわ上がっている';
                   return { s: 'ch1_3/scene3_2.ks', t: '*Q3_end', bg: 'bg_monitor.gif', bgm: 'bgm_daily.mp3', skip: true }; },
  4: function () { finalDay(); f.arrogant = 1; return { s: 'ch4_6/scene6_4.ks', t: '*c2_end', bg: 'bg_office_evening.gif', bgm: 'bgm_daily.mp3' }; },
  5: function () { base(6, 8); allTerms(); f.term_q = 12; f.term_ok = 10; f.hud_date = '1月14日'; f.hud_time = '13:00'; f.hud_place = '業務中'; f.tk_total = 1; f.tk_now = '#0115　全サービス停止（大規模障害）';
                   return { s: 'ch4_6/scene6_2.ks', t: '*Q5_end', bg: 'bg_meeting_room.gif', bgm: 'bgm_emergency.mp3', skip: true }; },
  6: function () { finalDay(); f.term_ok = 5; return { s: 'ch4_6/scene6_4.ks', t: '*c2_end', bg: 'bg_office_evening.gif', bgm: 'bgm_daily.mp3' }; },
  7: function () { base(4, 6); f.hud_date = '9月8日'; f.hud_time = '18:00'; f.hud_place = '退社'; f.tk_total = 2; f.tk_done = 2;
                   return { s: 'ch4_6/scene4_2.ks', t: '*c2_end', bg: 'bg_office_evening.gif', bgm: 'bgm_daily.mp3', skip: true }; },
  8: function () { base(1, 0); return { s: 'ch1_3/scene1_4.ks', t: '*start', skip: true }; },
  //END9 の赤い選択肢は、先輩の信頼度が6未満のときだけ出る（途中の選択肢で上がっても届かないように、2にしておく）
  9: function () { base(4, 6); f.t_senpai = 2; f.hud_date = '9月9日'; f.hud_time = '6:00'; f.hud_place = '夜明け';
                   return { s: 'ch4_6/scene4_3.ks', t: '*c1_end', bg: 'bg_office_dawn.gif', bgm: 'bgm_walk.mp3', skip: true }; },
  10: function () { base(5, 8); f.hud_date = '12月28日'; f.hud_time = '19:00'; f.hud_place = '忘年会'; f.tk_total = 2; f.tk_done = 2;
                    return { s: 'ch4_6/scene5_4.ks', t: '*c2_end', bg: 'bg_izakaya.gif', bgm: 'bgm_cheerful.mp3', skip: true }; }
};
var go = E[tf.dev_pick]();
tf.dev_storage = go.s; tf.dev_target = go.t; tf.dev_bg = go.bg || ''; tf.dev_bgm = go.bgm || ''; tf.dev_skip = !!go.skip;
[endscript]
[layopt layer="message0" visible="true"]
[showmenubutton]
#
[if exp="tf.dev_bg"]
[bg storage="&tf.dev_bg" time="300"]
[endif]
[if exp="tf.dev_bgm"]
[playbgm storage="&tf.dev_bgm"]
[endif]
[if exp="f.hud_date"]
[call storage="system/hud.ks"]
[endif]
;赤い選択肢が出るまで早送り（見張りは *start の iscript）
[if exp="tf.dev_skip"]
[eval exp="window.__devSkipOn = true"]
[skipstart]
[endif]
[jump storage="&tf.dev_storage" target="&tf.dev_target"]

;---------------------------------------
; パチスロ（帰るときは、このメニューに戻る）
;---------------------------------------
*slot
[cm]
[layopt layer="message0" visible="false"]
[free layer="2" name="dev_text"]
[ptext layer="2" name="dev_text" x="0" y="24" width="1280" align="center" size="30" bold="true" color="0xff9a7a" text="パチスロ"]
[ptext layer="2" name="dev_text" x="0" y="70" width="1280" align="center" size="18" color="0x9aa4c0" text="台の中の「神チェテスト」ボタン（K キー）で、神域ラッシュの確認もできる"]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="130"  text="所持金 100,000円で店へ"  target="*go_slot"  exp="f.money = 100000"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="192"  text="所持金 1,000,000円で店へ"  target="*go_slot"  exp="f.money = 1000000"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="254"  text="所持金 20,000円で店へ（座れないとき）"  target="*go_slot"  exp="f.money = 20000"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="560"  text="もどる"  target="*main"  ]
[s]

*go_slot
[cm]
[free layer="2" name="dev_text"]
[eval exp="f.dev_return = true; f.slot_count = 0; f.slot_total = 0"]
[showmenubutton]
@jump storage="system/slot.ks"

;---------------------------------------
; お仕事のミニゲーム（遊んだら、このメニューに戻る）
;---------------------------------------
*tasks
[cm]
[layopt layer="message0" visible="false"]
[free layer="2" name="dev_text"]
[ptext layer="2" name="dev_text" x="0" y="20" width="1280" align="center" size="30" bold="true" color="0xff9a7a" text="お仕事のミニゲーム"]
[glink  color="black"  storage="dev/menu.ks"  size="18"  x="60"  width="480"  y="74"  text="wires（LANケーブルをつなぐ）"  target="*go_task"  exp="f.task_type = 'wires'"  ]
[glink  color="black"  storage="dev/menu.ks"  size="18"  x="680"  width="480"  y="74"  text="card（社員証をかざす）"  target="*go_task"  exp="f.task_type = 'card'"  ]
[glink  color="black"  storage="dev/menu.ks"  size="18"  x="60"  width="480"  y="126"  text="code（認証コードを入れる）"  target="*go_task"  exp="f.task_type = 'code'"  ]
[glink  color="black"  storage="dev/menu.ks"  size="18"  x="680"  width="480"  y="126"  text="mail（宛先を振り分ける）"  target="*go_task"  exp="f.task_type = 'mail'"  ]
[glink  color="black"  storage="dev/menu.ks"  size="18"  x="60"  width="480"  y="178"  text="files（ファイルを片付ける）"  target="*go_task"  exp="f.task_type = 'files'"  ]
[glink  color="black"  storage="dev/menu.ks"  size="18"  x="680"  width="480"  y="178"  text="cloud（クラウドへ置く）"  target="*go_task"  exp="f.task_type = 'cloud'"  ]
[glink  color="black"  storage="dev/menu.ks"  size="18"  x="60"  width="480"  y="230"  text="update（アップデートを見守る）"  target="*go_task"  exp="f.task_type = 'update'"  ]
[glink  color="black"  storage="dev/menu.ks"  size="18"  x="680"  width="480"  y="230"  text="log（エラーの行を探す）"  target="*go_task"  exp="f.task_type = 'log'"  ]
[glink  color="black"  storage="dev/menu.ks"  size="18"  x="60"  width="480"  y="282"  text="shredder（書類をシュレッダーへ）"  target="*go_task"  exp="f.task_type = 'shredder'"  ]
[glink  color="black"  storage="dev/menu.ks"  size="18"  x="680"  width="480"  y="282"  text="coffee（コーヒーを入れる）"  target="*go_task"  exp="f.task_type = 'coffee'"  ]
[glink  color="black"  storage="dev/menu.ks"  size="18"  x="60"  width="480"  y="334"  text="parts（パソコンの部品をはめる）"  target="*go_task"  exp="f.task_type = 'parts'"  ]
[glink  color="black"  storage="dev/menu.ks"  size="18"  x="680"  width="480"  y="334"  text="terminal（コマンドを打つ）"  target="*go_task"  exp="f.task_type = 'terminal'"  ]
[glink  color="black"  storage="dev/menu.ks"  size="18"  x="60"  width="480"  y="386"  text="phish 1（あやしいメール：フィッシング）"  target="*go_task"  exp="f.task_type = 'phish'; f.task_variant = 1"  ]
[glink  color="black"  storage="dev/menu.ks"  size="18"  x="680"  width="480"  y="386"  text="phish 2（あやしいメール：標的型攻撃）"  target="*go_task"  exp="f.task_type = 'phish'; f.task_variant = 2"  ]
[glink  color="black"  storage="dev/menu.ks"  size="18"  x="60"  width="480"  y="438"  text="perm（権限を決める）"  target="*go_task"  exp="f.task_type = 'perm'"  ]
[glink  color="black"  storage="dev/menu.ks"  size="18"  x="680"  width="480"  y="438"  text="password（強いパスワード）"  target="*go_task"  exp="f.task_type = 'password'"  ]
[glink  color="black"  storage="dev/menu.ks"  size="18"  x="60"  width="480"  y="490"  text="graph（グラフを見張る）"  target="*go_task"  exp="f.task_type = 'graph'"  ]
[glink  color="black"  storage="dev/menu.ks"  size="18"  x="680"  width="480"  y="490"  text="もどる"  target="*main"  ]
[s]

*go_task
[cm]
[free layer="2" name="dev_text"]
[eval exp="f.task_who = ''; f.task_count = f.task_count || 0; f.task_fast = f.task_fast || 0"]
[bg storage="bg_team_desk.gif" time="200"]
[call storage="system/task.ks"]
[bg storage="bg_black.png" time="200"]
@jump target="*tasks"

;---------------------------------------
; エンディングのあと（第6章で終わったことにして、全部の用語を覚えた状態で）
;---------------------------------------
*after_end
[cm]
[free layer="2" name="dev_text"]
[call storage="dev/all_terms.ks"]
[eval exp="f.terms = Object.assign({}, tf.DEV_ALL_TERMS); f.tr_chapter = '第6章'"]
@jump storage="system/after_end.ks"

*staffroll
[cm]
[free layer="2" name="dev_text"]
@jump storage="system/staffroll.ks"

;---------------------------------------
; 記録の操作（セーブデータとは別に残る記録 sf を、まとめて入れる／消す）
;---------------------------------------
*records
[cm]
[layopt layer="message0" visible="false"]
[free layer="2" name="dev_text"]
[iscript]
var sf = TYRANO.kag.variable.sf, ends = 0;
for (var i = 1; i <= 10; i++) if (sf['end' + i]) ends++;
tf.dev_rec = '用語図鑑　' + Object.keys(sf.terms || {}).length + ' / 115　　見たエンディング　' + ends + ' / 10　　章セレクト　' +
  (sf.dev_unlock ? '全章（開発者モード）' : (sf.reach_ch6 ? '第6章まで' : sf.reach_ch2 ? '途中まで' : 'まだ出ない'));
[endscript]
[ptext layer="2" name="dev_text" x="0" y="24" width="1280" align="center" size="30" bold="true" color="0xff9a7a" text="記録の操作"]
[ptext layer="2" name="dev_text" x="0" y="72" width="1280" align="center" size="20" color="0xfdf6e3" text="&tf.dev_rec"]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="130"  text="用語図鑑を、全部うめる"  target="*rec_terms"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="192"  text="エンディングを、全部見たことにする"  target="*rec_ends"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="254"  text="章セレクトを、全章ひらく／もどす"  target="*rec_unlock"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="316"  text="記録を全部消す（はじめて遊ぶ状態）"  target="*rec_clear"  ]
[glink  color="black"  storage="dev/menu.ks"  size="22"  x="340"  width="600"  y="560"  text="もどる"  target="*main"  ]
[s]

*rec_terms
[call storage="dev/all_terms.ks"]
[eval exp="sf.terms = Object.assign({}, tf.DEV_ALL_TERMS)"]
@jump target="*records"

*rec_ends
[eval exp="for (var i = 1; i <= 10; i++) sf['end' + i] = true"]
@jump target="*records"

*rec_unlock
[eval exp="sf.dev_unlock = !sf.dev_unlock"]
@jump target="*records"

*rec_clear
[iscript]
sf.terms = {}; sf.dev_unlock = false;
for (var i = 1; i <= 10; i++) sf['end' + i] = false;
for (var c = 2; c <= 6; c++) sf['reach_ch' + c] = false;
[endscript]
@jump target="*records"
