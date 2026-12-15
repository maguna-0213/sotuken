;=========================================
; 第6章 3日目（1月15日）
; 「仕事の1日」の形：夜明け → 復旧の準備（チケット #0115 のつづき）→ 布陣の確認 → 復旧の実行と、お詫び（#0116）→ 日報 → 終業後 → 自宅
; この日の問題：完全性・可用性・機密性・デュプレックスシステム・お詫び・再発防止の報告書
;   右上に「今の状況」（system/hud.ks）、チケットは system/ticket.ks、タスクは system/task.ks、日報は system/nippo.ks
;=========================================

*start
[cm]
[clearfix]
[start_keyconfig]

;日の始まりの演出
[eval exp="f.tr_date = '1月15日'; f.tr_skip = ''"]
[call storage="system/transition.ks" target="*day"]

;=========================================
; 【朝】
;=========================================
[eval exp="f.hud_time = '6:00'; f.hud_place = '夜明け'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_walk.mp3" restart="false"]

;[bg storage="（オフィス（早朝））" time="500"]
[bg storage="bg_office_dawn.gif" time="500"]

#
第6章 3日目。午前6時。[p]
徹夜の、オフィス。みんな、疲れた顔を、している。[p]

;[場面：リストアが、完了する]

;[効果音：「ピッ」と、完了の音]
[playse storage="se_beep.mp3"]
#同期
おい、リストア、完了したぜ！[p]
#おまえ
本当に！？[p]
#先輩
全力で、よくやったぜ！ 新人！[p]
#リーダー
……ここからが、本番だよ[p]
リストアが終わったのは、データだけ。壊れたディスクの交換と、動作確認が、残ってる[p]
#おまえ
はい[p]
#リーダー
今日は、一日、復旧作業だね[p]

;[場面：社長が、入ってくる]

#社長
……状況は[p]
#リーダー
リストアは、完了しました。これから、機器の交換と、動作確認です[p]
#社長
……そうか[p]
お客様への説明は[p]
#営業
……午前中に、こっちが、行く[p]
#社長
……頼む[p]
新人[p]
#おまえ
はい[p]
#社長
いいか、よく聞け……今日が、勝負だ[p]
全員で、乗り切れよ[p]

;[選択肢：1回目（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：リーダーの信頼度＋1
;選択肢3：営業の信頼度＋1
;選択肢4：同期の信頼度＋1
;※どれを選んでも、次の場面につながる
#
復旧作業の、前に、誰かに、声をかける？
;選択肢のボタンの間かくがそろっていなかったので、横に広げて1行にし、縦の間かくを75にそろえた
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="24"  x="60"  width="1040"  y="120"  text="先輩に、「今日も、よろしくお願いします」と、言う"  target="*c1_1"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="24"  x="60"  width="1040"  y="195"  text="リーダーに、「手順を、確認させてください」と、言う"  target="*c1_2"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="24"  x="60"  width="1040"  y="270"  text="営業に、「お客様対応、お願いします」と、頼む"  target="*c1_3"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="24"  x="60"  width="1040"  y="345"  text="同期に、「機器の交換、よろしく」と、頼む"  target="*c1_4"  ]
[s]

*c1_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
おう！ 延長戦だろうが、PK戦だろうが、走り切るぜ！[p]
#おまえ
（徹夜明けなのに、一番元気だ）[p]
@jump target="*c1_end"

*c1_2
[cm]
[eval exp="f.t_leader += 1"]
;◆2を選んだ場合
#リーダー
うん、確認しよう。手順は、急がば回れ、だね[p]
#おまえ
（手順書の端に、魚肉ソーセージのシールが貼ってある）[p]
@jump target="*c1_end"

*c1_3
[cm]
[eval exp="f.t_eigyo += 1"]
;◆3を選んだ場合
#営業
……任せろ。……客の前では、言葉を、増やす[p]
#おまえ
（営業さんの「言葉を増やす」は、少し見てみたい）[p]
@jump target="*c1_end"

*c1_4
[cm]
[eval exp="f.t_douki += 1"]
;◆4を選んだ場合
#同期
おう、任せろ！ ……今日は、本当に、任せていいぜ[p]
#おまえ
（その「本当に」が、頼もしい）[p]
;→ 次の場面へ
@jump target="*c1_end"

*c1_end

;――朝会：引き継ぎと、今日のチケット――
[eval exp="f.hud_time = '7:00'; f.hud_place = '朝会'"]
[call storage="system/hud.ks"]
#リーダー
朝会ね。……一晩、おつかれさま。今日は、いよいよ復旧だよ[p]
[eval exp="f.tk_total = 2"]
;=========================================
; 【業務前半】（問題5問）復旧作業の準備と、情報セキュリティの基本
;=========================================
[eval exp="f.correct_am = 0"]
[eval exp="f.hud_time = '8:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：会議室。リーダーが、整理する]
[bg storage="bg_meeting_room.gif" time="500"]

#リーダー
復旧作業の前に、情報セキュリティの、3つの要素を、確認しよう[p]
機密性、完全性、可用性。それぞれの意味、わかるかな？[p]
[eval exp="f.tk_no = '#0115'; f.tk_from = '監視システム'; f.tk_title = '（つづき）全サービス停止の、復旧'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：完全性――
#リーダー
情報セキュリティには、3つの柱があるんだ。まず「完全性」。データが正しくて、こわれてないこと[p]
入力した本人じゃない人が、もう一回チェックすると、まちがいに気づけるよね[p]
[eval exp="f.terms['完全性'] = '情報が、正しく、こわれていない状態であること。入力した人以外がチェックするなどで高める'; f.toast = '用語図鑑に「完全性」を記録した'"]
[call storage="system/toast.ks"]

;Q1 完全性／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q1】[r]
情報セキュリティの要素である機密性、完全性及び可用性のうち、完全性を高める例として、最も適切なものはどれか。
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="データの入力者以外の者が、入力されたデータの正しさをチェックする。"  target="*Q1_ok"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="データを外部媒体に保存するときは、暗号化する。"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="データを処理するシステムに予備電源を増設する。"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="324"  text="ファイルに読出し用パスワードを設定する。"  target="*Q1_ng"  ]
[s]

*Q1_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#リーダー
正しさを守る工夫が、完全性を高めるんだ。リストア後の確認も、同じだね[p]
#
【解説】完全性は、情報が正確で、書き換えられたり壊れたりしていないこと。別の人が正しさを確認するのは、完全性を高める。暗号化とパスワードは機密性、予備電源は可用性。[p]
@jump target="*Q1_end"

*Q1_ng
[cm]
[eval exp="f.wrong_today.push('完全性')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
正確さを保つ性質が、完全性だよ。暗号化は機密性、予備電源は可用性だね[p]
#
【解説】完全性は、情報が正確で、書き換えられたり壊れたりしていないこと。別の人が正しさを確認するのは、完全性を高める。暗号化とパスワードは機密性、予備電源は可用性。[p]
@jump target="*Q1_end"

*Q1_end

;――学ぶ：可用性――
#先輩
2つ目は「可用性」！ 使いたいときに、いつでも使えるってことだ！[p]
キーパーが一人しかいなかったら、ケガしたら終わりだろ？ だから、控えを用意しとくんだぜ！[p]
[eval exp="f.terms['可用性'] = '使いたいときに、いつでも使える状態であること。機械を二重にするなどで高める'; f.toast = '用語図鑑に「可用性」を記録した'"]
[call storage="system/toast.ks"]

;Q2 可用性／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q2】[r]
情報セキュリティの観点から、システムの可用性を高める施策の例として、最も適切なものはどれか。
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="生体認証を採用する。"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="デジタル署名を行う。"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="データを暗号化する。"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="324"  text="ハードウェアを二重化する。"  target="*Q2_ok"  ]
[s]

*Q2_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#リーダー
サービスが止まった今回は、可用性の危機だったね[p]
#
【解説】可用性は、必要なときに、ちゃんと使えること。機器を二重にしておけば、1台が壊れても、止まりにくい。生体認証と暗号化は機密性、デジタル署名は完全性の対策。[p]
@jump target="*Q2_end"

*Q2_ng
[cm]
[eval exp="f.wrong_today.push('可用性')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
止まらないための工夫が、可用性。機器の二重化が、その例だよ[p]
#
【解説】可用性は、必要なときに、ちゃんと使えること。機器を二重にしておけば、1台が壊れても、止まりにくい。生体認証と暗号化は機密性、デジタル署名は完全性の対策。[p]
@jump target="*Q2_end"

*Q2_end

[eval exp="f.terms['機密性'] = '許可された人だけが、情報にアクセスできるようにすること'; f.toast = '用語図鑑に「機密性」を記録した'"]
[call storage="system/toast.ks"]

;Q3 機密性／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q3】[r]
許可された人だけが、情報に、アクセスできるようにする性質は？
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="完全性"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="機密性"  target="*Q3_ok"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="可用性"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="324"  text="透過性"  target="*Q3_ng"  ]
[s]

*Q3_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#リーダー
個人情報や、顧客データを、守る要素だね[p]
@jump target="*Q3_end"

*Q3_ng
[cm]
[eval exp="f.wrong_today.push('機密性')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
許可された人だけが、見られること。それが、機密性だよ[p]
@jump target="*Q3_end"

*Q3_end
#リーダー
データセンターで、ケーブルを、つなぎ直そう。新しい予備の機械にも、つないでね[p]
;タスク：データセンターのケーブルを、つなぎ直す
[eval exp="f.task_type = 'wires'; f.task_who = 'leader'"]
[call storage="system/task.ks"]

;[場面：業務前半の終わり]

#リーダー
ここまでが、準備だね[p]
午後から、本格的な復旧作業に、入るよ[p]
その前に、昼休みに、誰が何を担当するか、確認しよう[p]

;=========================================
; 【昼休み】（布陣の確認）
;=========================================
[eval exp="f.hud_time = '12:00'; f.hud_place = '昼休み'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_easygoing.mp3" restart="false"]
;※この日の昼休みは、「布陣の確認」。信頼度が、基準以上のキャラが、役割を担当する

;[場面：対策本部]

#リーダー
状況を、整理しよう[p]
復旧には、4つの役割が、必要なんだ[p]
機器の交換、動作確認、手順とデータの確認、お客様への説明[p]

;▼分岐（各キャラの信頼度で、駆けつけるかどうかが決まる）
[if exp="f.t_senpai >= 6"]
;◆【先輩】の信頼度が、基準以上のとき
#先輩
俺に、任せろ！ 動作確認は、全力でやるぜ！[p]
声が大きくても、気にするな！ 今日は、気合いだぜ！[p]
#おまえ
先輩……ありがとうございます[p]
#先輩
礼は、いらねェ！ 俺たちは、チームだぜ！[p]

[else]
;◆【先輩】の信頼度が、基準未満のとき
#先輩
すまねェ、新人！ 別件の、緊急対応が入った！[p]
#先輩
動作確認は、お前に任せる！[p]
#おまえ
えっ、僕一人で、ですか[p]
#先輩
マニュアルがある！ 全力で、頑張れ！[p]
;※動作確認は、主人公が、一人で行う。時間がかかる
[endif]

[if exp="f.t_leader >= 6"]
;◆【リーダー】の信頼度が、基準以上のとき
#リーダー
手順と、データの整合性の確認は、俺に任せて[p]
君が、1年間で成長した姿を、信じてるよ[p]
#おまえ
リーダー……ありがとうございます[p]

[else]
;◆【リーダー】の信頼度が、基準未満のとき
#リーダー
sry。社長への報告で、手が離せないんだ[p]
#リーダー
手順書は、渡しておくね。確認は、君にお願い[p]
#おまえ
はい……[p]
;※手順と整合性の確認は、主人公が、行う。ミスが起きやすい
[endif]

[if exp="f.t_eigyo >= 6"]
;◆【営業】の信頼度が、基準以上のとき
#営業
……客への説明は、こっちが、全部やる[p]
……お前は、復旧に、専念しろ[p]
……頼りにしてる。……褒めてはいない[p]
#おまえ
営業さん……ありがとうございます[p]

[else]
;◆【営業】の信頼度が、基準未満のとき
#営業
……客対応、全部は無理。……別の客の対応もある[p]
#営業
……そこの。客への説明のメールは、お前が書け[p]
#おまえ
えっ、僕が[p]
#営業
……内容は、確認する。……書くのは、お前[p]
;※お客様への説明は、主人公が、一部、担当する
[endif]

[if exp="f.t_douki >= 6"]
;◆【同期】の信頼度が、基準以上のとき
#同期
機器の交換は、オデに任せろ！[p]
#おまえ
えっ、機械が、苦手なのに[p]
#同期
大丈夫だ。1年かけて、ドアも、プリンタも、克服したからよ[p]
お前が、1年間、教えてくれたから、できるんだ[p]
#おまえ
……ありがとう[p]
#同期
今度は、オデが、お前を助ける番だぜ。……今度の『任せろ』は、本物だ[p]

[else]
;◆【同期】の信頼度が、基準未満のとき
#同期
わりィ。機械の交換は、まだ自信がなくてよ[p]
#同期
でも、記録と連絡は、全力でやるぜ[p]
#おまえ
ありがとう。それだけでも、助かる[p]
[endif]
;※機器の交換は、主人公が、行う。ただし、同期も、サポートする

;=========================================
; 【業務後半】（問題5問）復旧の実行と、再発防止
;=========================================
[eval exp="f.hud_time = '13:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_emergency.mp3" restart="false"]

;[場面：データセンター。壊れたディスクの、交換作業]
[bg storage="bg_datacenter.gif" time="500"]

#
午後。復旧作業が、本格的に、始まった。[p]

;▼分岐（同期の信頼度で、場面が変わる）
[if exp="f.t_douki >= 6"]
;◆同期の信頼度が、基準以上のとき（同期が、機器の交換を担当）
#同期
電源を、切って……慎重に、ディスクを、外して[p]
新しいディスクを、ゆっくり、差し込んで[p]
#おまえ
完璧だよ！[p]
#同期
できたぜ！ 電源を入れ直すのも、忘れねェ！[p]
#先輩
同期が、機械を克服したっス！ ゴールだぜ！[p]
#おまえ
1年前の、同期とは、別人だ[p]
#同期
お前の、おかげだぜ[p]
;※同期の成長が、物語の、感動ポイント

[else]
;◆同期の信頼度が、基準未満のとき（主人公が、機器の交換を担当）
#おまえ
……電源を、切って、ディスクを、外して[p]
#おまえ
新しいディスクを、……あれ、向きが、違う[p]
;（サポート役）
#同期
その向き、逆だぜ[p]
#おまえ
ありがとう。……入った[p]
[endif]
;※時間はかかるが、同期が、サポートしてくれる
[eval exp="f.hud_time = '13:00'; f.hud_place = '復旧作業'"]
[call storage="system/hud.ks"]

;――学ぶ：デュプレックスシステム――
#リーダー
二重にする方法にも、いろいろあるんだ。待機している方が、ふだんは別の仕事もしてるタイプもあるよ[p]
[eval exp="f.terms['デュプレックスシステム'] = 'ふだん動く系と、故障に備えて待機しながら別の処理もする系の、2つで構成するシステム'; f.toast = '用語図鑑に「デュプレックスシステム」を記録した'"]
[call storage="system/toast.ks"]

;Q4 冗長化（デュプレックスシステム）／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q4】[r]
通常稼働する系と、その系の故障に備えて待機しながら別の処理も実行する系の、二つの系で構成されるコンピュータシステムはどれか。
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="クライアントサーバシステム"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="デュアルシステム"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="デュプレックスシステム"  target="*Q4_ok"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="324"  text="ピアツーピアシステム"  target="*Q4_ng"  ]
[s]

*Q4_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#リーダー
今回の、再発防止の大事な対策だね[p]
#
【解説】デュプレックスシステムは、主の系と待機の系で、二重にしておくやり方。主の系が壊れたら、待機の系が引き継ぐので、全体は止まらない。[p]
@jump target="*Q4_end"

*Q4_ng
[cm]
[eval exp="f.wrong_today.push('デュプレックスシステム')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
待機する系を用意して、1つ壊れても止めない。それが冗長化の考え方だよ[p]
#
【解説】デュプレックスシステムは、主の系と待機の系で、二重にしておくやり方。主の系が壊れたら、待機の系が引き継ぐので、全体は止まらない。[p]
@jump target="*Q4_end"

*Q4_end
[call storage="system/ticket.ks" target="*close"]
[eval exp="f.tk_no = '#0116'; f.tk_from = '営業部'; f.tk_title = 'お客さま全員に、お詫びのメールを送る'"]
[call storage="system/ticket.ks" target="*in"]
;[場面：パソコンの画面に、AIが、現れる]

#AI
……こんにちは。私の、正確さは、……70%に、なりました[p]
#おまえ
少し、回復したな[p]
#AI
復旧作業は、順調ですね。……1つ、ご提案が、あります[p]
データの確認は、サンプリングで、十分です。全データを、確認する必要は、ありません[p]
時間の、節約に、なります[p]
#リーダー
…………[p]
#先輩
確認を、省くのか……？[p]

;――学ぶ：お詫び――
#営業
……謝るときは、言いわけをするな。……何が起きて、次はどう防ぐか。それを伝えろ[p]
[eval exp="f.terms['お詫び'] = '障害でお客さまに迷惑をかけたら、事実の説明と、再発防止策を、誠意をもって伝える'; f.toast = '用語図鑑に「お詫び」を記録した'"]
[call storage="system/toast.ks"]

;Q5 お客様への謝罪／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q5】[r]
障害で、お客様に、ご迷惑をかけた。謝罪のポイントは？
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="事実の説明と、再発防止策を、誠意をもって伝える"  target="*Q5_ok"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="言い訳を、して、納得してもらう"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="連絡しない"  target="*Q5_ng"  ]
[s]

*Q5_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#営業
……その通り。誠意が、一番伝わる[p]
@jump target="*Q5_end"

*Q5_ng
[cm]
[eval exp="f.wrong_today.push('お詫び')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#営業
……言い訳より、誠意と、再発防止[p]
@jump target="*Q5_end"

*Q5_end
#営業
……宛先。客どうしのアドレスは、見せるな[p]
;タスク：お詫びメールの宛先を、TO・CC・BCC に振り分ける
[eval exp="f.task_type = 'mail'; f.task_who = 'eigyo'"]
[call storage="system/task.ks"]

[eval exp="f.terms['再発防止の報告書'] = '事実・原因・対応・再発防止策を書く報告書'; f.toast = '用語図鑑に「再発防止の報告書」を記録した'"]
[call storage="system/toast.ks"]

;Q6 再発防止の報告書／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q6】[r]
再発防止の、報告書に、書くべき内容として、適切なものは？
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="事実、原因、対応、再発防止策"  target="*Q6_ok"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="今日の天気"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="誰が悪いか、だけ"  target="*Q6_ng"  ]
[s]

*Q6_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#リーダー
夏に、学んだことだね[p]
@jump target="*Q6_end"

*Q6_ng
[cm]
[eval exp="f.wrong_today.push('再発防止の報告書')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
責めるためじゃなく、次に活かすための書類だよ[p]
@jump target="*Q6_end"

*Q6_end
[call storage="system/ticket.ks" target="*close"]

;[場面：復旧が、完了する]

;[効果音：「ピッ」と、完了の音]
[playse storage="se_beep.mp3"]
#おまえ
サービス、再開しました！[p]
;[効果音：画面が、緑に、変わっていく]
[playse storage="se_chime_pinpon.mp3"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]
#同期
全部、緑になったぜ！ ウオォォォッ！[p]
#先輩
やったぞ！ 全力で、やったぜ！[p]
#リーダー
……ありがとう。みんな[p]
#営業
……客にも、復旧の連絡を入れた。『ありがとう』と、言われた[p]
#おまえ
本当ですか[p]
#営業
……ああ。お前たちの、おかげ[p]
#社長
…………[p]
……ふっ。全員、ご苦労だったぜ[p]
#全員
えっ[p]
#社長
何だ。何か、言いたいことでも、あるのか[p]
;（ツッコミ）
#おまえ
いえ。『ご苦労様』は、目上から目下に使う言葉ですが、社長なら、正しい使い方です[p]
#先輩
社長が、全員をねぎらったっス！[p]
;（そう言って、静かに、サンバのステップを踏んだ）
#社長
いいか、よく聞け……今日だけだぜ[p]

;=========================================
; 【日報】今日やったことをまとめて、提出する
;=========================================
[eval exp="f.hud_time = '17:30'; f.hud_place = '日報'"]
[call storage="system/hud.ks"]
[call storage="system/nippo.ks"]
[if exp="f.day_rate >= 0.8"]
#リーダー
全部、元に戻ったね。……みんなのおかげだよ[p]
[elsif exp="f.day_rate >= 0.5"]
#先輩
試合終了！ 延長戦まで、よく走ったぜ！[p]
[else]
#リーダー
今日は、言葉より、行動の日だったね。見直しは、明日でいいよ[p]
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
徹夜から、丸2日。復旧は、完了した。[p]
みんな、ぐったりしているが、笑顔だ。[p]

;[選択肢：終業後（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：同期の信頼度＋1
;選択肢3：リーダーの信頼度＋1
;選択肢4：営業の信頼度＋1
#
今夜は、誰と、時間を過ごす？
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="24"  x="290"  width="700"  y="120"  text="先輩と、復旧の成功を、祝う"  target="*c2_1"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="24"  x="290"  width="700"  y="195"  text="同期と、機械を克服した、喜びを、分かち合う"  target="*c2_2"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="24"  x="290"  width="700"  y="270"  text="リーダーと、今回の、反省を、整理する"  target="*c2_3"  ]
[glink  color="black"  storage="ch4_6/scene6_3.ks"  size="24"  x="290"  width="700"  y="345"  text="営業と、お客様からの、感謝の声を、聞く"  target="*c2_4"  ]
[s]

*c2_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
新人！ お前は、本当に、立派になったぜ！[p]
俺が育てたと言いたいが、お前自身の力だ！[p]
#おまえ
先輩の、全力の、指導のおかげです[p]
;（涙目）
#先輩
泣かせるじゃねェか！[p]

;先輩の信頼度が、10以上のときだけ、このキー選択肢が出る（結婚エンドへの、条件の1つ）
[if exp="f.t_senpai >= 10"]
#
先輩の目に、涙が、光っている。[p]
#おまえ
（……1年間、ずっと、この人の背中を、追いかけてきた）[p]

;=========================================
;★キー選択肢（選んだ答えで、エンディングが変わる）
;  演出：効果音 → 画面を赤く染める → 画面が揺れる → 選択肢が小刻みに揺れ続ける
;=========================================
[playse storage="se_chime_pinpon.mp3"]
;画面を赤く染める（色を乗算で重ねる。選択肢のボタンより下に重なるので、ボタンは染まらない）
[layermode name="key_red" color="0xff2020" mode="multiply" opacity="150" time="300"]
;選択肢を揺らす動き（左右に6ピクセル）
[keyframe name="key_shake"]
[frame p="0%" x="0"]
[frame p="25%" x="-6"]
[frame p="75%" x="6"]
[frame p="100%" x="0"]
[endkeyframe]
[quake count="3" time="300" hmax="10"]
#
先輩に、何を伝える？
[glink  color="red"  name="key_btn"  storage="ch4_6/scene6_3.ks"  size="24"  x="290"  width="700"  y="120"  text="「来年も、よろしくお願いします」と伝える"  target="*key_confess_1"  ]
[glink  color="red"  name="key_btn"  storage="ch4_6/scene6_3.ks"  size="24"  x="290"  width="700"  y="195"  text="「先輩のことが、好きです」と伝える"  target="*key_confess_2"  ]
[kanim name="key_btn" keyframe="key_shake" time="150" count="infinite"]
[s]

*key_confess_1
[cm]
[free_layermode name="key_red" time="300"]
#先輩
おう！ 来年も、全力で、走るぞ！[p]
@jump target="*key_confess_end"

*key_confess_2
[cm]
[free_layermode name="key_red" time="300"]
[eval exp="f.confess = 1"]
#おまえ
……先輩。僕、先輩のことが、好きです[p]
#先輩
…………[p]
……な、何だ、急に！ 今のは、オフサイドだぜ！[p]
#おまえ
（……オフサイドかどうかは、明日、わかる気がする）[p]
@jump target="*key_confess_end"

*key_confess_end

[endif]

@jump target="*c2_end"

*c2_2
[cm]
[eval exp="f.t_douki += 1"]
;◆2を選んだ場合
#同期
機械が、怖くなくなったんだ[p]
1年前は、ドアが怖かった[p]
#おまえ
今は、ディスクの交換が、できる[p]
#同期
お前の、おかげだ。ありがとな[p]
#おまえ
こちらこそ。同期が、いなかったら、続けられなかった[p]

@jump target="*c2_end"

*c2_3
[cm]
[eval exp="f.t_leader += 1"]
;◆3を選んだ場合
#リーダー
今回の障害で、備えの大切さが、証明されたね[p]
君がバックアップを軽視しなかったから、救われたんだよ[p]
#おまえ
リーダーの、話を、聞いていたからです[p]
#リーダー
……ありがとう。……大事な夜だから、保存しとく？[p]
#おまえ
……今日は、保存したいです[p]
@jump target="*c2_end"

*c2_4
[cm]
[eval exp="f.t_eigyo += 1"]
;◆4を選んだ場合
#営業
……客から、感謝のメールが、届いた[p]
……『次も、御社にお願いしたい』と[p]
#おまえ
本当ですか[p]
#営業
……ああ。お前の報告と、対応が、大きかった[p]
……褒めてない。事実[p]
;（笑）
#おまえ
わかってます[p]
@jump target="*c2_end"

*c2_end

;=========================================
; 【自宅】（リザルト）
;=========================================
[call storage="system/home.ks"]

;次のファイルへ
@jump storage="ch4_6/scene6_4.ks"
