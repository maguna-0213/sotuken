
[cm]
;右上の「今の状況」とチケットのカードを消す（ゲームの途中からタイトルに戻ったとき用）
[free layer="2" name="hud"]
[free layer="2" name="ticket_card"]

@clearstack
@bg storage ="title.png" time=100
@wait time = 200

*start

[button x=135 y=230 graphic="title/button_start.png" enterimg="title/button_start2.png"  target="gamestart" keyfocus="1"]
[button x=135 y=320 graphic="title/button_load.png" enterimg="title/button_load2.png" role="load" keyfocus="2"]
;用語図鑑（これまでに覚えた用語。セーブデータに関係なく見られる）・エンディング一覧（見たエンディングを確認する）
[button x=135 y=410 graphic="title/button_zukan.png" enterimg="title/button_zukan2.png" storage="system/zukan.ks" keyfocus="3"]
[button x=135 y=500 graphic="title/button_ending.png" enterimg="title/button_ending2.png" storage="ending/list.ks" keyfocus="4"]
[button x=135 y=590 graphic="title/button_config.png" enterimg="title/button_config2.png" role="sleepgame" storage="config.ks" keyfocus="5"]

;章セレクト（第2章を始めたことがあるときだけ出る。開発メニューの「章セレクトを、全章ひらく」を使うと、いつでも出る）
[glink  color="black"  storage="system/chapter_select.ks"  size="22"  x="880"  width="260"  y="640"  text="章をえらぶ"  cond="sf.reach_ch2 || sf.dev_unlock"  ]

;▼開発用（本番では、ここから「▲開発用」までの行と、data/scenario/dev フォルダを消す）
;左上の「開発メニュー」から、章・エンディングの手前・パチスロ・ミニゲームなどへ、すぐ飛べる（dev/menu.ks）
[glink  color="black"  storage="dev/menu.ks"  size="18"  x="16"  width="170"  y="14"  text="開発メニュー"  target="*start"  ]
;▲開発用

[s]

*gamestart
;一番最初のシナリオファイルへジャンプする
@jump storage="ch1_3/scene1_1.ks"



