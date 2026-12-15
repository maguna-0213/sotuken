;=========================================
; パチスロ（ST機「障害討伐」）
; 自宅のドア → 「パチスロに行く」から [jump] で来て、帰るときは自宅に [jump] で戻る。
;
; 流れ
;   店の前 → 台を選ぶ（ST機4台。データを見て選ぶ）→ 台の画面を重ねて遊ぶ → 精算して帰る
;   通常時はなく、座るときに「ST購入代」30,000円を払って、いきなりSTから遊ぶ。
;   メダルは 1枚 = 20円（1,000円で50枚）。精算も1枚20円。だから、座るには 31,000円 いる。
;   台の中身（抽選）は data/others/st_slot/st_engine.js、画面は st_screen.js（知り合いが作った台）。
;   設定（1〜6）で、バトルの勝ちやすさが変わる。還元率は 設定1 約80% 〜 設定6 約110%。
;
;   ※ 前の6台（data/others/slot/）・GOLDEN（golden/）・こおりくん（koori/）は、いったん廃止。
;     ファイルは消さずに残してある。
;
; 使う変数
;   f.money        … 所持金
;   f.slot_count   … パチスロに行った回数（あとで、ギャンブルのエンディングの条件に使う）
;   f.slot_total   … パチスロの通算の収支（円。マイナスなら負けている）
;   f.slot_hall    … 今夜の4台のデータ（設定は見えない）
;   f.slot_pick    … 選んだ台（f.slot_hall の何番目か）
;   f.slot_frame   … 座る台の種類（今は 'st' だけ）
;   f.slot_result  … 精算したときの結果（投資・回収など）
;=========================================

*start
[cm]
[layopt layer="message0" visible="true"]
[bg storage="bg_pachinko_front.gif" time="500"]
[playbgm storage="bgm_cheerful.mp3" restart="false"]

;台のデータを作るために、ST機の中身（抽選）だけを読み込む（2回目からは読み込まない）
[if exp="!window.StSlot"]
[loadjs storage="st_slot/st_engine.js"]
[endif]

[eval exp="f.slot_count = (f.slot_count || 0) + 1; f.slot_total = f.slot_total || 0"]
#
駅前のパチスロ店。夜の街で、いちばん明るい場所だ。[p]
#おまえ
（ここの台は、ぜんぶST機。座るだけで30,000円。……そのかわり、いきなり戦いから始まる）[p]

;今夜の4台を作る。設定（1〜6）はランダムで、プレイヤーには見えない。
;データの数字は、その設定の台で、今日STが何回買われたかを、実際に回して作る（高い設定ほど、ボーナスが多く出やすい）。
[iscript]
window.pickSetting = function () {
  var r = Math.random();
  if (r < 0.40) return 1;
  if (r < 0.65) return 2;
  if (r < 0.80) return 3;
  if (r < 0.90) return 4;
  if (r < 0.96) return 5;
  return 6;
};
f.slot_hall = [];
for (var i = 0; i < 4; i++) {
  var setting = pickSetting();
  var buys = 4 + Math.floor(Math.random() * 9);   // 今日、STが買われた回数（4〜12回）
  var bonus = 0, maxGet = 0;
  for (var k = 0; k < buys; k++) {
    var m = StSlot.createMachine({ setting: setting });
    m.on(function (e) {
      if (e.type === "bonusEnd") bonus++;
      if (e.type === "stEnd") maxGet = Math.max(maxGet, e.data.chainMedals || 0);   // 一連のSTで取れた枚数
    });
    var g = 0;
    while (m.lever() && g < 20000) g++;
  }
  f.slot_hall.push({
    no: 201 + i, setting: setting, buys: buys, bonus: bonus, maxGet: maxGet,
    label: "No." + (201 + i) + "　ST購入 " + buys + "回　ボーナス " + bonus + "回　最大 " + maxGet.toLocaleString() + "枚"
  });
}
[endscript]

*aisle
[cm]
[bg storage="bg_hall_aisle.gif" time="400"]
#
（どの台に座ろう。上のデータを、よく見て選ぼう。ST機は、座るだけで30,000円）
[glink  color="black"  storage="system/slot.ks"  size="22"  x="190"  width="900"  y="40"   text="&f.slot_hall[0].label"  target="*sit_frame"  exp="f.slot_pick = 0; f.slot_frame = 'st'"  ]
[glink  color="black"  storage="system/slot.ks"  size="22"  x="190"  width="900"  y="115"  text="&f.slot_hall[1].label"  target="*sit_frame"  exp="f.slot_pick = 1; f.slot_frame = 'st'"  ]
[glink  color="black"  storage="system/slot.ks"  size="22"  x="190"  width="900"  y="190"  text="&f.slot_hall[2].label"  target="*sit_frame"  exp="f.slot_pick = 2; f.slot_frame = 'st'"  ]
[glink  color="black"  storage="system/slot.ks"  size="22"  x="190"  width="900"  y="265"  text="&f.slot_hall[3].label"  target="*sit_frame"  exp="f.slot_pick = 3; f.slot_frame = 'st'"  ]
[glink  color="black"  storage="system/slot.ks"  size="22"  x="390"  width="500"  y="370"  text="やっぱり、帰る"  target="*go_home"  ]
[s]

;---------------------------------------
; 台に座って遊ぶ。どの台かは f.slot_frame（今は 'st' だけ）。
; 画面は data/others/st_slot/ の index.html を iframe で重ねて出す。
; 「精算」（Esc）を押すと、台から postMessage で結果が届いて *leave へ進む（f.slot_result）。
;---------------------------------------
*sit_frame
[cm]
; ST機は、ST購入代（30,000円）とメダル代（1,000円）が払えないと座れない
[if exp="f.slot_frame == 'st' && f.money < 31000"]
#
（ST機は、座るだけで30,000円。メダル代も入れたら31,000円はいる。……今の所持金じゃ、足りない）[p]
@jump target="*aisle"
[endif]
[layopt layer="message0" visible="false"]
[hidemenubutton]
[stopbgm]
[bg storage="bg_hall_aisle.gif" time="300"]
[iscript]
(function () {
  // いったん廃止した台（GOLDEN・こおりくん）も、ここに書いておけば、また座れるようにできる
  var MACHINES = {
    golden: { src: "./data/others/golden/index.html", source: "golden-slot" },
    koori:  { src: "./data/others/koori/index.html",  source: "koori-slot" },
    st:     { src: "./data/others/st_slot/index.html", source: "st-slot", query: "&price=30000" }
  };
  var m = MACHINES[f.slot_frame] || MACHINES.st;
  // 設定は、台えらびで選んだ台のもの（ST機）。ほかの台は、店の置き方（1が多め、6はまれ）で決める
  var setting = (f.slot_frame === "st" && f.slot_hall[f.slot_pick]) ? f.slot_hall[f.slot_pick].setting : pickSetting();
  var c = TYRANO.kag.config || {};
  var v = parseInt(c.defaultSeVolume, 10);
  var vol = isNaN(v) ? 1 : Math.max(0, Math.min(1, v / 100));
  // BGMの音量（台の中の曲は、ノベルゲームのBGMの音量にそろえる）
  var bv = parseInt(c.defaultBgmVolume, 10);
  var bgmVol = isNaN(bv) ? 1 : Math.max(0, Math.min(1, bv / 100));

  var done = false;
  var finish = function (res) {
    if (done) return;
    done = true;
    window.removeEventListener("message", onMessage);
    clearTimeout(readyTimer);
    if (frame.parentNode) frame.parentNode.removeChild(frame);
    f.slot_result = res;
    f.money = res.money;
    f.slot_total += res.back - res.invest;
    TYRANO.kag.ftag.startTag("jump", { storage: "system/slot.ks", target: "*leave" });
  };
  // 台が開けなかった・途中で落ちたとき：お金は動かさずに店を出る
  var fail = function (why) {
    if (window.console) console.error("[" + m.source + "] " + why);
    finish({ money: f.money, invest: 0, back: 0, games: 0, at: 0, maxGet: 0, error: true });
  };
  var onMessage = function (e) {
    var d = e.data || {};
    if (d.source !== m.source) return;
    if (d.type === "ready") { clearTimeout(readyTimer); frame.focus(); return; }
    if (d.type === "close" && d.result) finish(d.result);
  };

  var frame = document.createElement("iframe");
  frame.id = "slot_frame";
  frame.src = m.src + "?embed=1&money=" + f.money + "&setting=" + setting + "&vol=" + vol + "&bgm=" + bgmVol + (m.query || "");
  frame.setAttribute("allowtransparency", "true");
  frame.style.cssText = "position:absolute;left:0;top:0;width:1280px;height:720px;border:0;z-index:9000;background:transparent;";
  window.addEventListener("message", onMessage);
  var readyTimer = setTimeout(function () { fail("台を開けませんでした"); }, 15000);
  try {
    (document.querySelector(".tyrano_base") || document.body).appendChild(frame);
  } catch (err) {
    fail("台を開けませんでした " + err);
  }
})();
[endscript]
[s]

*leave
[cm]
[showmenubutton]
[playbgm storage="bgm_walk.mp3"]
[layopt layer="message0" visible="true"]
[bg storage="bg_street_night.gif" time="500"]
[if exp="f.slot_result.error"]
#
台の調子が悪いようだ。店員さんが、メダルを精算してくれた。[p]
[endif]
#
投資 [emb exp="f.slot_result.invest.toLocaleString()"] 円、回収 [emb exp="f.slot_result.back.toLocaleString()"] 円。（[emb exp="f.slot_result.games"] ゲーム）[p]
[if exp="f.slot_result.back - f.slot_result.invest > 0"]
#おまえ
（……勝った。財布が、あったかい。これが、続けばいいのに）[p]
[elsif exp="f.slot_result.invest == 0"]
#おまえ
（見るだけで、帰ってきた。……えらいぞ、おれ）[p]
[else]
#おまえ
（……負けた。この金額があれば、何が買えたんだろう）[p]
[endif]

*go_home
[cm]
;▼開発用（開発メニューから来たときは、開発メニューに戻る。本番では、ここから「▲開発用」までの行を消す）
[if exp="f.dev_return"]
[eval exp="f.dev_return = false"]
[jump storage="dev/menu.ks"]
[endif]
;▲開発用
@jump storage="system/home.ks" target="*hub"
