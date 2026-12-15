;=========================================
; 第5章 1日目（11月9日）
; 「仕事の1日」の形：朝会 → チケット #1109（来期の予算資料）→ 昼休み → #1110（社長の宿題：BCP）→ 日報 → 終業後 → 自宅
; この日の問題：経常利益・SWOT分析・PDCAサイクル・株主総会・AIの答えの確認・BCP
;   右上に「今の状況」（system/hud.ks）、チケットは system/ticket.ks、タスクは system/task.ks、日報は system/nippo.ks
;=========================================

*start
[cm]
[clearfix]
[start_keyconfig]
;章セレクトで、この章を選べるようにする
[eval exp="sf.reach_ch5 = true"]

;章の始まり：章ごとの判定のために、問題の数を数え直す
[eval exp="f.term_q = 0; f.term_ok = 0"]
[eval exp="f.tr_chapter = '第5章'; f.tr_title = '全財産ビンゴの夜'; f.tr_date = '11月9日'; f.tr_skip = '～ 1か月後 ～'"]
[call storage="system/transition.ks" target="*chapter"]

;=========================================
; 【朝】
;=========================================
[eval exp="f.hud_time = '8:50'; f.hud_place = '出社'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_walk.mp3" restart="false"]

;[bg storage="（真っ白な画面（時間経過の演出））" time="500"]
[bg storage="bg_white.png" time="500"]

#
第4章が終わって、1か月が過ぎた。[p]
11月。朝の空気が、ぐっと、冷たくなった。[p]

;[bg storage="（オフィス（朝））" time="500"]
;[場面：会社の前（秋）]
[bg storage="bg_company_front_autumn.gif" time="500"]

第5章 1日目。入社して、7か月。[p]
#同期
おはよう！ 今日は、ドアが半分しか開かなかったぜ[p]
#おまえ
それは、ドアの故障では[p]
#同期
おう。でも、挟まれなかったから、勝ちだ！[p]
;（ツッコミ）
#おまえ
勝ちの、基準が、低い[p]

;[場面：オフィスに入る]
[bg storage="bg_office.gif" time="500"]
;[場面：オフィスが、静かで、穏やか]

#
今日は、障害も、アラートも、ない。[p]
#先輩
平和だな！ 練習試合がない日も、いいもんだぜ！[p]
#リーダー
こういう日に、基礎を固めるんだよ[p]
#営業
……平和でも、営業は、忙しい[p]
#おまえ
（今日は、穏やかな一日になりそうだ）[p]

;[場面：社長が、突然、入ってくる]

;[効果音：ドアが、バーンと、開く]
[playse storage="se_hatch_open_close.mp3"]
#社長
ふっ……全員、集まれ[p]
#先輩
おお、社長が、サンバの衣装を着てるっス！[p]
#リーダー
先輩、しっ[p]
#社長
いいか、よく聞け……今日は、経営の話をするぜ[p]
#おまえ
経営、ですか[p]
#社長
お前たちは、IT技術だけ知っていればいい、と思っていないか[p]
#おまえ
いえ、そんなことは[p]
;（腰を振りながら）
#社長
違うぜ……会社が潰れたら、技術も、仕事も、なくなるんだ[p]
#同期
踊りながら、大事なこと言ってるぜ……[p]
;（ツッコミ）
#おまえ
サンバ経営セミナーだ[p]

;[選択肢：1回目（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：同期の信頼度＋1
;選択肢3：営業の信頼度＋1
;※どれを選んでも、次の場面につながる
#
社長の、話を、聞く前に、どうする？
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="24"  x="290"  width="700"  y="120"  text="先輩の隣に座って、一緒にメモを取る"  target="*c1_1"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="24"  x="290"  width="700"  y="195"  text="同期の隣に座って、一緒に聞く"  target="*c1_2"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="24"  x="290"  width="700"  y="270"  text="営業の隣に座って、社長の話の、解説を、聞く"  target="*c1_3"  ]
[s]

*c1_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
よし、メモの準備だぜ！ 社長の話は、ボールの軌道より読めないからな！[p]
#おまえ
（先輩でも、読めないんだ）[p]
@jump target="*c1_end"

*c1_2
[cm]
[eval exp="f.t_douki += 1"]
;◆2を選んだ場合
#同期
なあ、あの衣装、どこで買ったんだろうな[p]
#おまえ
（気になるのは、そこなんだ）[p]
@jump target="*c1_end"

*c1_3
[cm]
[eval exp="f.t_eigyo += 1"]
;◆3を選んだ場合
#営業
……社長の話。……あとで、要点だけ、教える[p]
#おまえ
（解説してくれるらしい。言葉は少ないけど）[p]
;→ 次の場面へ
@jump target="*c1_end"

*c1_end

;――朝会：引き継ぎと、今日のチケット――
[eval exp="f.hud_time = '9:00'; f.hud_place = '朝会'"]
[call storage="system/hud.ks"]
#リーダー
朝会ね。引き継ぎは「アラートなし」。今日のお仕事は2件[p]
社長から、めずらしく「経営の話」の宿題が来てるよ[p]
[eval exp="f.tk_total = 2"]
;=========================================
; 【業務前半】（問題5問）経営の基礎
;=========================================
[eval exp="f.correct_am = 0"]
[eval exp="f.hud_time = '9:30'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：会議室。社長が、ホワイトボードの前に立つ]
[bg storage="bg_meeting_room.gif" time="500"]

#社長
いいか、よく聞け……会社は、慈善事業じゃないぜ[p]
売上から、費用を引いた残りが、利益だ[p]
#おまえ
利益、ですね[p]
#社長
利益がなければ、給料も出ないぜ……[p]
#先輩
それは、切実っス！[p]
[eval exp="f.tk_no = '#1109'; f.tk_from = '経理部'; f.tk_title = '来期の予算資料を、まとめてほしい'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：経常利益――
#リーダー
会社のもうけには、何段階かあるんだ。売上から、仕入れの分を引いて、さらに、人件費なんかを引くと「営業利益」[p]
そこに、本業以外の収入を足して、本業以外の費用を引くと「経常利益」。たまたまの特別な損得は、まだ入れないよ[p]
[eval exp="f.terms['経常利益'] = '本業のもうけ（営業利益）に、本業以外の収入と費用を足し引きした利益。特別利益・特別損失は、まだ入れない'; f.toast = '用語図鑑に「経常利益」を記録した'"]
[call storage="system/toast.ks"]

;Q1 経常利益の計算／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
[font size="25"]
#
【Q1】[r]
次の損益計算書から求められる経常利益は何百万円か。（単位：百万円）[r]
売上高 10,000　売上原価 5,000　販売費及び一般管理費 4,600　営業外収益 1,200　営業外費用 1,000　特別利益 30　特別損失 50
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="400"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="580"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="600"  target="*Q1_ok"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="324"  text="5,000"  target="*Q1_ng"  ]
[s]

*Q1_ok
[cm]
[resetfont]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#社長
ふっ……経常利益は、本業と、それ以外の収支をあわせた、会社の体力だぜ[p]
#
【解説】売上高－売上原価＝売上総利益（5,000）。そこから販売費及び一般管理費を引くと、営業利益（400）。営業外収益を足して営業外費用を引くと、経常利益（600）。特別利益と特別損失は、経常利益のあとに加える。[p]
@jump target="*Q1_end"

*Q1_ng
[cm]
[eval exp="f.wrong_today.push('経常利益')"]
[resetfont]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#社長
営業利益に、営業外の収益を足して、営業外の費用を引く……いいか、よく聞け……何度も言わせるな[p]
#
【解説】売上高－売上原価＝売上総利益（5,000）。そこから販売費及び一般管理費を引くと、営業利益（400）。営業外収益を足して営業外費用を引くと、経常利益（600）。特別利益と特別損失は、経常利益のあとに加える。[p]
@jump target="*Q1_end"

*Q1_end

;――学ぶ：SWOT分析――
#先輩
SWOTは、試合前の作戦会議だ！ 自分たちの強みと弱み、これはチームの内側の話[p]
追い風になる「機会」と、向かい風の「脅威」は、外側の話。法律が変わってチャンスが来るのは、外側の追い風だぜ！[p]
[eval exp="f.terms['SWOT分析'] = '会社の強み・弱み（内側）と、機会・脅威（外側）を整理する方法'; f.toast = '用語図鑑に「SWOT分析」を記録した'"]
[call storage="system/toast.ks"]

;Q2 SWOT分析（機会）／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q2】[r]
ある業界への新規参入を検討している企業がSWOT分析を行った。分析結果のうち、機会に該当するものはどれか。
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="既存事業での成功体験"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="業界の規制緩和"  target="*Q2_ok"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="自社の商品開発力"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="324"  text="全国をカバーする自社の小売店舗網"  target="*Q2_ng"  ]
[s]

*Q2_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#社長
外の追い風が、機会だぜ……会社の現在地を知ることが、第一歩だ[p]
#
【解説】SWOT分析では、強みと弱みは会社の内側、機会と脅威は会社の外側の要因。規制緩和は、外側で起きる追い風なので、機会。[p]
@jump target="*Q2_end"

*Q2_ng
[cm]
[eval exp="f.wrong_today.push('SWOT分析')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#社長
強み、弱みは内側。機会、脅威は外側。……4つの頭文字だぜ[p]
#
【解説】SWOT分析では、強みと弱みは会社の内側、機会と脅威は会社の外側の要因。規制緩和は、外側で起きる追い風なので、機会。[p]
@jump target="*Q2_end"

*Q2_end
;[場面：社長が、突然、声を、落とす]

#社長
……うちの強みは、何だと思う[p]
#おまえ
えっ[p]
#社長
……お前たちだぜ[p]
#おまえ
……！[p]
;（急に、サンバのステップを再開する）
#社長
……いや、何でもない。続けるぜ[p]
#同期
今、さらっと、いいこと言ったよな[p]
#先輩
社長、照れてるっスね！[p]
#社長
いいか、よく聞け……照れてない[p]
;※社長の、まれに優しい一面。すぐに、奇行に戻る

;――学ぶ：PDCAサイクル――
#リーダー
計画して、やってみて、ちゃんとできたか測って、直す。これをぐるぐる回すのが「PDCA」だよ[p]
Plan、Do、Check、Act。数字で、計画どおりか測るのは、どこかな[p]
[eval exp="f.terms['PDCAサイクル'] = '計画（Plan）→実行（Do）→点検・評価（Check）→改善（Act）を回して、仕事をよくしていく考え方'; f.toast = '用語図鑑に「PDCAサイクル」を記録した'"]
[call storage="system/toast.ks"]

;Q3 PDCAサイクル（Check）／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q3】[r]
PDCAサイクルで業務を運営している。KPIなどの指標をもとに、業務の実施状況が計画どおりかを測定・評価する段階は、PDCAのどれか。
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="Plan（計画）"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="Do（実行）"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="Check（点検・評価）"  target="*Q3_ok"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="324"  text="Act（処置・改善）"  target="*Q3_ng"  ]
[s]

*Q3_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#社長
確認と改善を、繰り返せ……ふっ[p]
#
【解説】PDCAは、計画（Plan）、実行（Do）、点検（Check）、改善（Act）を回す考え方。指標で、計画どおりに進んでいるかを測る段階が、点検（Check）。[p]
@jump target="*Q3_end"

*Q3_ng
[cm]
[eval exp="f.wrong_today.push('PDCAサイクル')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#社長
計画、実行、確認、改善。指標で測るのは、確認の段階だぜ[p]
#
【解説】PDCAは、計画（Plan）、実行（Do）、点検（Check）、改善（Act）を回す考え方。指標で、計画どおりに進んでいるかを測る段階が、点検（Check）。[p]
@jump target="*Q3_end"

*Q3_end
#リーダー
古い予算の書類が、山になってるね。取引先の名前が入ってるものは、シュレッダーね[p]
;タスク：古い書類をシュレッダーへ、ほかは棚へ
[eval exp="f.task_type = 'shredder'; f.task_who = 'leader'"]
[call storage="system/task.ks"]
[call storage="system/ticket.ks" target="*close"]

;[場面：業務前半の終わり]

#社長
前半は、ここまでだ。昼飯を、食え[p]
#先輩
社長、今日は、よくしゃべるっスね[p]
#社長
しゃべってない。……踊りながら、説明している[p]
#おまえ
（自覚はあったんだ）[p]

;=========================================
; 【昼休み】（先輩の評価）
;=========================================
[eval exp="f.hud_time = '12:00'; f.hud_place = '昼休み'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_easygoing.mp3" restart="false"]

;[場面：社員食堂]
[bg storage="bg_cafeteria.gif" time="500"]

#先輩
前半の成績、見せてみろ！[p]

;▼分岐（午前の正解数 f.correct_am で切り替え）
[if exp="f.correct_am >= 3"]
;◆3問とも正解のとき
#先輩
経営の話も、バッチリだな！ 視野が、広がってるぜ！[p]

[elsif exp="f.correct_am >= 2"]
;◆2問正解のとき
#先輩
いい調子だぜ！ 後半も、頑張れ！[p]

[else]
;◆1問以下のとき
#先輩
ドンマイだ！ 経営の用語は、馴染みが薄いからな！ 後半に、取り返すぞ！[p]
[endif]

;[場面：営業が、近づく]

#営業
……そこの[p]
#おまえ
はい[p]
#営業
……社長の話。どう思った[p]
#おまえ
踊ってましたが、会社のことを真剣に考えているのは、伝わりました[p]
#営業
……そうか[p]
……社長は、変わってるが、社員の給料は、一度も、遅らせたことがない[p]
#おまえ
えっ[p]
#営業
……創業以来、一度も。自分の給料を、削ってでも、払ってる[p]
#おまえ
……そうなんですか[p]
#営業
……そういう人。……誰にも、言うな[p]
#おまえ
（社長の、見方が、少し、変わった）[p]
;※社長の、隠れた一面を、営業が、教える
#同期
寒くなってきたな！ あったかいコーヒー、頼むぜ！[p]
;タスク：あったかいコーヒーを入れる
[eval exp="f.task_type = 'coffee'; f.task_who = 'douki'"]
[call storage="system/task.ks"]

;=========================================
; 【業務後半】（問題5問）会社の仕組みと、ITの役割
;=========================================
[eval exp="f.hud_time = '13:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：午後・研修室。リーダーが、講師]
[bg storage="bg_training_room.gif" time="500"]

#リーダー
後半は、会社の仕組みと、ITの役割を、考えよう[p]
ITは、会社のあらゆる部分を、支えてるんだよ[p]
[eval exp="f.tk_no = '#1110'; f.tk_from = '社長'; f.tk_title = 'BCP（事業継続計画）の、たたき台を作れ'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：株主総会――
#社長
ふっ……会社で一番えらいのは、社長じゃない。いいか、よく聞け……[p]
#リーダー
会社の持ち主は、株主なんだ。株主が集まる「株主総会」が、一番大事なことを決めるんだよ[p]
[eval exp="f.terms['株主総会'] = '株式会社で、いちばん上の決まりごとを決める場。会社の持ち主である株主が集まる'; f.toast = '用語図鑑に「株主総会」を記録した'"]
[call storage="system/toast.ks"]

;Q4 株式会社の最高意思決定機関／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q4】[r]
株式会社の最高意思決定機関はどれか。
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="株主総会"  target="*Q4_ok"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="監査役会"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="代表取締役"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="324"  text="取締役会"  target="*Q4_ng"  ]
[s]

*Q4_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#リーダー
出資者が、会社の所有者なんだ[p]
#
【解説】株式会社は、お金を出す株主と、経営を行う人が別。株主が集まる株主総会が、会社の最も大事なことを決める場。[p]
@jump target="*Q4_end"

*Q4_ng
[cm]
[eval exp="f.wrong_today.push('株主総会')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
株主が集まって決める場が、株主総会。会社の、最高の意思決定機関だよ[p]
#
【解説】株式会社は、お金を出す株主と、経営を行う人が別。株主が集まる株主総会が、会社の最も大事なことを決める場。[p]
@jump target="*Q4_end"

*Q4_end

;[場面：パソコンの画面に、AIが、現れる]

#AI
こんにちは！ 経営の、お手伝いを、します！ 100%、確実です！[p]
会社の、コストを削減する、最高の方法を、お教えします！[p]
運用チームを、全員、解雇して、AIだけで、24時間、運用してください！[p]
#先輩
俺たちを、解雇だと！？ レッドカードだぜ！[p]
#おまえ
…………[p]
#リーダー
おやおや。ちょっと、待とうか[p]
#同期
AI、人事に、口出しすんなよ[p]
;（会議室の外から、聞いていて）
#社長
……何だと[p]
;※社長が、ドアの外から、顔を出す。場が、凍りつく
[eval exp="f.terms['AIの答えの確認'] = 'AIは、自信満々にまちがえることがある。使う前に、人が正しいか確かめる'; f.toast = '用語図鑑に「AIの答えの確認」を記録した'"]
[call storage="system/toast.ks"]

;Q5 AI提案の見極め（経営の提案）／2択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;選択肢1（f.ai_ok＋1）
;※「AIに給料は払っとらん」は、7月の章末のバッドエンドの、決めゼリフ。ここでは、別の意味（AIは責任を取らない）で使われる
;※AIの正確さの数字ネタは、この日は、封印（0%のあと、静かに退場）
#
【Q5】[r]
AIの、経営提案を、どう扱う？
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="影響やリスクを、確認して、採用しない"  target="*Q5_ok"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="そのまま、採用する"  target="*Q5_ng"  ]
[s]

*Q5_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.ai_ok += 1"]
#
【正解！】[l][r]
#おまえ
24時間、運用するのは、人の判断が、必要です[p]
AIが、間違えたとき、誰が、気づいて、止めるんですか[p]
#社長
……ふっ。その通りだ[p]
いいか、よく聞け……AIに、給料は、払っとらん。だが、AIが責任を取ってくれるわけでもないぜ[p]
@jump target="*Q5_end"

*Q5_ng
[cm]
[eval exp="f.wrong_today.push('AIの答えの確認')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#社長
いいか、よく聞け……却下だ[p]
#リーダー
AIは、道具だよ。責任は、取ってくれないんだ[p]
@jump target="*Q5_end"

*Q5_end
;[場面：AIが、画面から、静かに、消える]

#AI
…………[p]
#おまえ
今日は、AIが、何も、言わないで、消えた[p]
#同期
落ち込んでんのかな[p]
#先輩
AIも、反省する時期だな！[p]

;――学ぶ：BCP――
#リーダー
地震や大きな障害が起きても、会社の大事な仕事を止めないために、前もって作っておく計画[p]
それを「BCP」、事業継続計画っていうよ。バックアップも、その一部なんだ[p]
[eval exp="f.terms['BCP'] = '事業継続計画。災害や大きな障害が起きても、大事な仕事を止めない・早く再開するための計画'; f.toast = '用語図鑑に「BCP」を記録した'"]
[call storage="system/toast.ks"]

;Q6 BCP（事業継続計画）／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;※第6章の、大規模障害への、伏線
[font size="25"]
#
【Q6】[r]
大規模な災害などによって、企業活動を支える重要な情報システムに障害が発生したような場合でも、企業活動の継続を可能にするために、あらかじめ策定する計画はどれか。
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="BCP"  target="*Q6_ok"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="BPR"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="ERP"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="22"  x="60"  width="1040"  y="324"  text="RFP"  target="*Q6_ng"  ]
[s]

*Q6_ok
[cm]
[resetfont]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#リーダー
冬の、大事なテーマにもなるよ[p]
#
【解説】BCPは、事業継続計画。災害や障害が起きても、大事な事業を止めない、または早く再開するための計画。バックアップも、その一部。[p]
@jump target="*Q6_end"

*Q6_ng
[cm]
[eval exp="f.wrong_today.push('BCP')"]
[resetfont]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
事業を止めない計画。BCPだよ。覚えておいてね[p]
#
【解説】BCPは、事業継続計画。災害や障害が起きても、大事な事業を止めない、または早く再開するための計画。バックアップも、その一部。[p]
@jump target="*Q6_end"

*Q6_end
#リーダー
BCPの準備として、まずはバックアップを取り直そう。進み具合を見ててね[p]
;タスク：バックアップの処理を、見守る（失敗したら、やり直す）
[eval exp="f.task_type = 'update'; f.task_who = 'leader'"]
[call storage="system/task.ks"]
[call storage="system/ticket.ks" target="*close"]

;[場面：業務後半の終わり]

#リーダー
今日の勉強は、ここまでだね[p]
#先輩
なんだか、会社の中が、ピッチ全体みたいに、広く見えてきたぜ！[p]
#おまえ
はい。ITだけじゃなくて、会社全体を、見る目が、少し、できた気がします[p]
#リーダー
それが、今日の一番の収穫だね。おkだよ[p]

;=========================================
; 【日報】今日やったことをまとめて、提出する
;=========================================
[eval exp="f.hud_time = '17:30'; f.hud_place = '日報'"]
[call storage="system/hud.ks"]
[call storage="system/nippo.ks"]
[if exp="f.day_rate >= 0.8"]
#社長
ふっ……経営の話も、わかってきたようだな[p]
[elsif exp="f.day_rate >= 0.5"]
#リーダー
経営の言葉は、なじみがないよね。でも、仕事の意味が、見えてくるよ[p]
[else]
#リーダー
お金の計算は、むずかしいよね。机で、ゆっくり見直そう[p]
[endif]

;=========================================
; 【終業後】（誰と過ごすか）
;=========================================
[eval exp="f.hud_time = '18:00'; f.hud_place = '退社'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：夕方・オフィス]
[bg storage="bg_office_evening.gif" time="500"]

#
穏やかな一日が、終わった。[p]
窓の外は、もう、暗い。冬が、近づいている。[p]

;[選択肢：終業後（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：同期の信頼度＋1
;選択肢3：リーダーの信頼度＋1
;選択肢4：営業の信頼度＋1
#
今日の夕方、誰と過ごす？
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="24"  x="290"  width="700"  y="120"  text="社長の話について、先輩と、語り合う"  target="*c2_1"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="24"  x="290"  width="700"  y="195"  text="同期と、会社の、経営について、おさらいする"  target="*c2_2"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="24"  x="290"  width="700"  y="270"  text="リーダーに、会社の将来を、聞く"  target="*c2_3"  ]
[glink  color="black"  storage="ch4_6/scene5_1.ks"  size="24"  x="290"  width="700"  y="345"  text="営業に、社長の、隠れた一面について、もう少し、聞く"  target="*c2_4"  ]
[s]

*c2_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
社長は、変わってるが、本当はいい人だぜ！[p]
俺は、前から知ってたっス！[p]
#おまえ
本当ですか[p]
#先輩
……たぶん[p]
;（ツッコミ）
#おまえ
たぶん、は、余計です[p]

@jump target="*c2_end"

*c2_2
[cm]
[eval exp="f.t_douki += 1"]
;◆2を選んだ場合
#同期
利益、SWOT、KPI。覚える用語が、多いぜ[p]
#おまえ
全部、会社の、仕組みだからね[p]
#同期
オデ、プリンタを克服する前に、会社を経営できそうだぜ[p]
#おまえ
それは、順番が、おかしい[p]

@jump target="*c2_end"

*c2_3
[cm]
[eval exp="f.t_leader += 1"]
;◆3を選んだ場合
#リーダー
会社の将来、か。俺は、この会社が好きだよ[p]
社長は変わってるけど、社員を大事にしてるのが、わかるからね[p]
#おまえ
リーダーも、そう、思いますか[p]
#リーダー
そうだね。……内緒だよ[p]

@jump target="*c2_end"

*c2_4
[cm]
[eval exp="f.t_eigyo += 1"]
;◆4を選んだ場合
#営業
……社長は、創業のとき、ずっと一人で、会社を支えてた[p]
……だから、社員に、厳しい。守りたいから[p]
#おまえ
そうなんですか[p]
#営業
……変な行動は、照れ隠しの、癖みたいなもの。……許してやれ[p]
#おまえ
（社長を、少し、理解できた気がする）[p]
@jump target="*c2_end"

*c2_end

;=========================================
; 【自宅】（リザルト）
;=========================================
[call storage="system/home.ks"]

;次のファイルへ
@jump storage="ch4_6/scene5_2.ks"
