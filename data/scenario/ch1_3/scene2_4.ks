;=========================================
; 第2章 4日目（5月14日）
; 「仕事の1日」の形：朝会 → チケット #0530（報連相の練習）→ 昼休み → 第2章の総復習（#0531）→ 日報 → 終業後 → 自宅 → 章末の判定 → 給料日
; この日の問題：報告の相手・誤送信・優先順位・DNSの障害・tail・AIの答えの確認
;   右上に「今の状況」（system/hud.ks）、チケットは system/ticket.ks、タスクは system/task.ks、日報は system/nippo.ks
;=========================================

*start
[cm]
[clearfix]
[start_keyconfig]

;日の始まりの演出
[eval exp="f.tr_date = '5月14日'; f.tr_skip = ''"]
[call storage="system/transition.ks" target="*day"]

;=========================================
; 【朝】
;=========================================
[eval exp="f.hud_time = '8:50'; f.hud_place = '出社'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_walk.mp3" restart="false"]

;[bg storage="（オフィス（朝））" time="500"]
[bg storage="bg_office.gif" time="500"]

#
第2章 4日目。OJTも、もうすぐ、一区切りだ。[p]
#同期
あっという間だったな、5月[p]
#おまえ
ほんとに。まだ、6月に入った気がしない[p]
#同期
今日で、この章が終わりなんだよな[p]
#おまえ
うん。最後まで、油断しないでいこう[p]

;[場面：営業が、勢いよく入ってくる]

#営業
……そこの。来い[p]
#おまえ
はい、何でしょう[p]
#営業
……先週。客のシステム、つながりにくい件。調べると言ったな[p]
#おまえ
（あっ）[p]
#営業
……結果、まだ来てない。……客に聞かれて、答えられなかった[p]
#おまえ
す、すみません。調べて、先輩には、報告したんですが、営業さんには、言いそびれて[p]
#営業
……依頼したのは、こっち。……報告の相手も、こっちだ[p]
#同期
あ、あのォ……[p]
#営業
……後で[p]
#同期
……うっす[p]
;※営業の文句。主人公の「報連相」の、小さな失敗。ただし、営業の言い分は、筋が通っている

;[選択肢：1回目（営業への返事・固定イベント寄り）]
;選択肢1：営業の信頼度＋1
;選択肢2：営業の信頼度±0
;選択肢3：営業の信頼度－1
;※場面の判断なので3択。どれを選んでも、次の場面につながる。ただし、信頼度の増減が違う（変数を入れる段階で追加する）
#
営業に、どう返事をする？
;選択肢のボタンの間かくがそろっていなかったので、横に広げて1行にし、縦の間かくを75にそろえた
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="24"  x="60"  width="1040"  y="120"  text="「すみません。すぐに、状況をまとめて、報告します」と謝る"  target="*c1_1"  ]
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="24"  x="60"  width="1040"  y="195"  text="「先輩には、報告したので、伝わってると思いました」と言い訳する"  target="*c1_2"  ]
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="24"  x="60"  width="1040"  y="270"  text="黙って、うつむく"  target="*c1_3"  ]
[s]

*c1_1
[cm]
[eval exp="f.t_eigyo += 1"]
;◆1を選んだ場合
#営業
……よし。最初から、それを言え[p]
……依頼者に、返す。それが、基本。……覚えておけ[p]
#おまえ
はい、肝に銘じます[p]

@jump target="*c1_end"

*c1_2
[cm]
;◆2を選んだ場合
#営業
……言い訳[p]
……先輩に言ったから、伝わった、じゃない。……依頼した人に返すのが、報告[p]
#おまえ
（ぐうの音も出ない）[p]

@jump target="*c1_end"

*c1_3
[cm]
[eval exp="f.t_eigyo -= 1"]
;◆3を選んだ場合
#営業
……黙っていても、何も変わらない[p]
……失敗したら、認めて、次の行動を言え[p]
#おまえ
（……はい）[p]
;→ 次の場面へ
@jump target="*c1_end"

*c1_end

;――朝会：引き継ぎと、今日のチケット――
[eval exp="f.hud_time = '9:00'; f.hud_place = '朝会'"]
[call storage="system/hud.ks"]
#リーダー
朝会ね。今日で、OJTは一区切り。引き継ぎは「アラートなし」[p]
今日のお仕事は2件。午後は、第2章の総復習もかねて、新人にまとめて任せるよ[p]
[eval exp="f.tk_total = 2"]
;[場面：リーダーが、フォロー]

#リーダー
おやおや、営業。少し言いすぎだね。でも、言ってること自体は正しいよ[p]
新人さん。今日の問題で、報連相を、もう一度整理しようか[p]
#おまえ
はい。お願いします[p]

;=========================================
; 【業務前半】（問題5問）報連相の総まとめ（一般常識）
;=========================================
[eval exp="f.correct_am = 0"]
[eval exp="f.hud_time = '9:30'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：研修室]
[bg storage="bg_training_room.gif" time="500"]

#先輩
いいか、新人！ 今日のテーマは、報連相の本番だぜ！[p]
報告は、依頼した人に。連絡は、関係する人に。相談は、困る前に！ パスは、受け手を見て出すんだぜ！[p]
[eval exp="f.tk_no = '#0530'; f.tk_from = '営業部'; f.tk_title = '客先への報告メールを、代わりに送って'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：報告の相手――
#先輩
報連相の、最後の確認だ！ 仕事の結果は、だれに報告する？[p]
パスをくれた相手に、ちゃんと返す。それが、チームプレーだぜ！[p]
[eval exp="f.terms['報告の相手'] = '仕事の結果は、その仕事を頼んできた人に報告する'; f.toast = '用語図鑑に「報告の相手」を記録した'"]
[call storage="system/toast.ks"]

;Q1 報告の相手／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q1】[r]
上司Aから頼まれた仕事の結果を、報告する相手は？
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="22"  x="60"  width="1040"  y="120"  text="一番、偉い人"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="22"  x="60"  width="1040"  y="188"  text="同じチームの、先輩だけ"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="22"  x="60"  width="1040"  y="256"  text="依頼してきた、上司A"  target="*Q1_ok"  ]
[s]

*Q1_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
依頼した人に、返す。これが、基本だぜ！[p]
@jump target="*Q1_end"

*Q1_ng
[cm]
[eval exp="f.wrong_today.push('報告の相手')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
パスを出した人に、ボールを返すんだぜ！[p]
@jump target="*Q1_end"

*Q1_end

;[場面転換：同期が、そわそわしている]

#同期
なあ、さっきお客様にメール送ったんだけどよ……宛先、間違えたかもしれねェ[p]
#おまえ
えっ、どうしよう[p]
#先輩
落ち着け！ まず、何をするんだ！[p]
#同期
えっと……黙っておく？[p]
#おまえ
いや、それは、だめだと思う[p]
#同期
だよな……[p]
;※第1章の「報連相」の復習を、同期の失敗で、自然に入れる

;――学ぶ：誤送信――
#リーダー
メールを、間違った人に送っちゃうことを「誤送信」っていうよ[p]
こっそり何とかしようとすると、ひどくなるんだ。すぐ上の人に言えば、一緒に手を打てるからね[p]
[eval exp="f.terms['誤送信'] = 'メールを間違った宛先に送ってしまうこと。気づいたら、すぐに上司に報告して、指示をもらう'; f.toast = '用語図鑑に「誤送信」を記録した'"]
[call storage="system/toast.ks"]

;Q2 誤送信／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q2】[r]
メールを、間違った宛先に、送ってしまった。どうする？
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="22"  x="60"  width="1040"  y="120"  text="相手が気づくまで、待つ"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="22"  x="60"  width="1040"  y="188"  text="気づかなかったことにする"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="22"  x="60"  width="1040"  y="256"  text="すぐに、上司に報告して、指示をもらう"  target="*Q2_ok"  ]
[s]

*Q2_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
それだ！ 早い報告が、被害を小さくするぜ！[p]
@jump target="*Q2_end"

*Q2_ng
[cm]
[eval exp="f.wrong_today.push('誤送信')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
隠すほど、問題が大きくなる！ すぐに報告だぜ！[p]
@jump target="*Q2_end"

*Q2_end
#営業
……宛先。客先はBCC。……まちがえるな[p]
;タスク：報告メールの宛先を、TO・CC・BCC に振り分ける
[eval exp="f.task_type = 'mail'; f.task_who = 'eigyo'"]
[call storage="system/task.ks"]
#営業
……届いた。……悪くない[p]
[call storage="system/ticket.ks" target="*close"]

;――学ぶ：優先順位――
#先輩
一度に、3本のパスが来たらどうする？ 全部同時には、蹴れない！[p]
いつまでか、どれだけ大事か。それを見て、順番を決めるんだぜ！[p]
[eval exp="f.terms['優先順位'] = '複数の仕事があるとき、期限と重要さを確かめて、どれから手をつけるか決めること'; f.toast = '用語図鑑に「優先順位」を記録した'"]
[call storage="system/toast.ks"]

;Q3 優先順位／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q3】[r]
同時に、3つの依頼が来た。どうする？
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="22"  x="60"  width="1040"  y="120"  text="期限と重要度を、確認して、優先順位をつける"  target="*Q3_ok"  ]
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="22"  x="60"  width="1040"  y="188"  text="好きなものから、やる"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="22"  x="60"  width="1040"  y="256"  text="全部、同時に、やろうとする"  target="*Q3_ng"  ]
[s]

*Q3_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
優先順位が、仕事の腕を決めるぜ！[p]
@jump target="*Q3_end"

*Q3_ng
[cm]
[eval exp="f.wrong_today.push('優先順位')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
同時には、無理だ！ 順番を決めろ！[p]
@jump target="*Q3_end"

*Q3_end
;[場面：業務前半の終わり]

#先輩
前半は、ここまで！ ハーフタイムだぜ！[p]
#リーダー
前半の報連相の問題、よくできてたね[p]
#おまえ
ありがとうございます。さっきの失敗が、効きました[p]
#リーダー
失敗が、一番の先生だね[p]

;=========================================
; 【昼休み】（先輩の評価）
;=========================================
[eval exp="f.hud_time = '12:00'; f.hud_place = '昼休み'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_easygoing.mp3" restart="false"]

;[場面：休憩スペース]
[bg storage="bg_break_space.gif" time="500"]

#先輩
前半の成績、見せてみろ！[p]

;▼分岐（午前の正解数 f.correct_am で切り替え）
[if exp="f.correct_am >= 3"]
;◆3問とも正解のとき
#先輩
報連相が、体に入ってきたな！[p]
#営業
……（遠くから）……まあまあ[p]
#おまえ
（営業さんに、少し、認められた気がする）[p]

[elsif exp="f.correct_am >= 2"]
;◆2問正解のとき
#先輩
いい調子だぜ！ 後半は、総復習だ！[p]

[else]
;◆1問以下のとき
#先輩
ドンマイだぜ！ 報連相は、慣れだ！ 後半に、もう一度やるぞ！[p]
[endif]

;[場面：営業が、近づいてくる（昼休みの会話）]

#営業
……そこの[p]
#おまえ
はい[p]
#営業
……さっきは、言いすぎた。……だが、依頼者に報告するのは、本当に大事だ[p]
#おまえ
はい。次から、必ず、営業さんにも、報告します[p]
;（少し、照れくさそう）
#営業
……頼む[p]
#同期
営業さんが、謝ったぜ！[p]
#営業
……謝ってない[p]
#おまえ
（認めてはくれてるのかも）[p]
#同期
今日でOJT最後だってよ。最後のコーヒー、頼むぜ！[p]
;タスク：同期のために、コーヒーを入れる
[eval exp="f.task_type = 'coffee'; f.task_who = 'douki'"]
[call storage="system/task.ks"]

;=========================================
; 【業務後半】（問題5問）第2章の総復習
;=========================================
[eval exp="f.hud_time = '13:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：午後・会議室]
[bg storage="bg_meeting_room.gif" time="500"]

#先輩
後半は、5月と6月の総復習だぜ！ 今月学んだこと、全部出すぞ！[p]
[eval exp="f.tk_no = '#0531'; f.tk_from = 'リーダー'; f.tk_title = '第2章の総復習（ネットワーク・ログ・AI）'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：DNSの障害――
#リーダー
第2章のおさらいだよ。名前でサイトが開かないのに、数字の住所なら開く……[p]
電話帳が、こわれてるみたいな状態だね。どこが悪いか、考えてみて[p]
[eval exp="f.terms['DNSの障害'] = 'IPアドレスを直接入れると開くのに、名前（URL）だと開かないときは、DNSがうまく動いていない'; f.toast = '用語図鑑に「DNSの障害」を記録した'"]
[call storage="system/toast.ks"]

;Q4 DNSの障害／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;問題文が長いので、メッセージ欄を上に広げる（選択肢の下まで。答えたら元に戻す）
[position layer="message0" page="fore" top="388" height="320"]
[font size="22"]
#
【Q4】[r]
情報処理技術者試験の日程を確認するために、Webブラウザのアドレスバーに情報処理技術者試験センターのURL「https://www.jitec.ipa.go.jp/」を入力したところ、正しく入力しているにもかかわらず、何度入力しても接続エラーとなってしまった。そこで、あらかじめ調べておいたIPアドレスを使って接続したところ接続できた。接続エラーの原因として最も疑われるものはどれか。
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="22"  x="60"  width="1040"  y="120"  text="DHCPサーバの障害"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="22"  x="60"  width="1040"  y="188"  text="DNSサーバの障害"  target="*Q4_ok"  ]
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="22"  x="60"  width="1040"  y="256"  text="PCに接続されているLANケーブルの断線"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="22"  x="60"  width="1040"  y="324"  text="デフォルトルータの障害"  target="*Q4_ng"  ]
[s]

*Q4_ok
[cm]
[resetfont]
[position layer="message0" page="fore" top="488" height="220"]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#先輩
名前から住所を引く、電話帳が壊れてたんだな！[p]
#
【解説】IPアドレスを直接入力すると接続できたので、ネットワーク自体は生きている。名前からIPアドレスを引く役目のDNSサーバが、うまく働いていない。[p]
@jump target="*Q4_end"

*Q4_ng
[cm]
[eval exp="f.wrong_today.push('DNSの障害')"]
[resetfont]
[position layer="message0" page="fore" top="488" height="220"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
DNSは、名前と住所を結びつける電話帳だぜ！[p]
#
【解説】IPアドレスを直接入力すると接続できたので、ネットワーク自体は生きている。名前からIPアドレスを引く役目のDNSサーバが、うまく働いていない。[p]
@jump target="*Q4_end"

*Q4_end

;――学ぶ：tail――
#先輩
ログは、新しい記録が一番下にたまっていく！ だから、最後の部分を見るコマンドが便利だ[p]
しっぽ、って意味の「tail」だぜ！[p]
[eval exp="f.terms['tail'] = 'ファイルの最後の部分を表示するLinuxのコマンド。ログの新しい記録を見るときに使う'; f.toast = '用語図鑑に「tail」を記録した'"]
[call storage="system/toast.ks"]

;Q5 ログの確認／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q5】[r]
ログファイルの、最後の部分を、確認するコマンドは？
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="22"  x="60"  width="1040"  y="120"  text="cd"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="22"  x="60"  width="1040"  y="188"  text="mkdir"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="22"  x="60"  width="1040"  y="256"  text="pwd"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="22"  x="60"  width="1040"  y="324"  text="tail"  target="*Q5_ok"  ]
[s]

*Q5_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#先輩
しっぽを、見るんだったな！[p]
@jump target="*Q5_end"

*Q5_ng
[cm]
[eval exp="f.wrong_today.push('tail')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
tail は、しっぽ（最後）だぜ！[p]
@jump target="*Q5_end"

*Q5_end

[eval exp="f.terms['AIの答えの確認'] = 'AIは、自信満々にまちがえることがある。使う前に、人が正しいか確かめる'; f.toast = '用語図鑑に「AIの答えの確認」を記録した'"]
[call storage="system/toast.ks"]

;Q6 AI提案の見極め（総復習・検証イベント）／2択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;選択肢1（f.ai_ok＋1）
;※第2章の締めの検証イベント。Q6でDNSの意味を復習しているため、気づきやすくしてある
#先輩
最後に、AIに聞いてみるぜ。『DNSって、何？』[p]
#AI
DNSとは、メールを、送る仕組みです！ 100%、確実です！[p]
;（ツッコミ）
#おまえ
また、100%って言ってる[p]
#先輩
さあ、どうする？ シュートを決めるのは、お前だぜ！[p]
[font size="25"]
#
【Q6】[r]
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="22"  x="60"  width="1040"  y="120"  text="本当に正しいか、確認してから使う"  target="*Q6_ok"  ]
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="22"  x="60"  width="1040"  y="188"  text="そのまま採用する"  target="*Q6_ng"  ]
[s]

*Q6_ok
[cm]
[resetfont]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.ai_ok += 1"]
#
【正解！】[l][r]
#先輩
その調子だぜ！ DNSは、名前を、IPアドレスに直す仕組みだ！[p]
@jump target="*Q6_end"

*Q6_ng
[cm]
[eval exp="f.wrong_today.push('AIの答えの確認')"]
[resetfont]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
今日は、練習試合だ！ 間違いに気づくのも、勉強だぜ！[p]
@jump target="*Q6_end"

*Q6_end
#リーダー
最後に、机の書類を片付けてから、上がろうか。お客さまの名前が入ったものは、シュレッダーね[p]
;タスク：個人情報の書類をシュレッダーへ、ほかは棚へ
[eval exp="f.task_type = 'shredder'; f.task_who = 'leader'"]
[call storage="system/task.ks"]
[call storage="system/ticket.ks" target="*close"]
;[場面：業務後半の終わり]

#先輩
OJTの練習は、これで終わりだ！ よくやったぜ、新人ども！[p]
#同期
先輩、泣いてるっすか？[p]
#先輩
泣いてない！ 目に、汗が入っただけだぜ！[p]
#おまえ
（先輩、熱い）[p]

;=========================================
; 【日報】今日やったことをまとめて、提出する
;=========================================
[eval exp="f.hud_time = '17:30'; f.hud_place = '日報'"]
[call storage="system/hud.ks"]
[call storage="system/nippo.ks"]
[if exp="f.day_rate >= 0.8"]
#リーダー
OJT、おつかれさま。報連相も、AIの確認も、ばっちりだったね[p]
[elsif exp="f.day_rate >= 0.5"]
#先輩
OJT完走だ！ 明日の面談も、胸を張っていけ！[p]
[else]
#リーダー
明日の面談の前に、見直す用語を、もう一度だけ確認しておこうね[p]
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
第2章の、最後の夕方。外は、雨が降り始めている。[p]

;[選択肢：終業後（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：同期の信頼度＋1
;選択肢3：リーダーの信頼度＋1
;選択肢4：営業の信頼度＋1
#
今日の夕方、誰と過ごす？
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="24"  x="290"  width="700"  y="120"  text="先輩と、今月の振り返りをする"  target="*c2_1"  ]
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="24"  x="290"  width="700"  y="195"  text="同期と、章の終わりを祝う"  target="*c2_2"  ]
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="24"  x="290"  width="700"  y="270"  text="リーダーに、この1か月の成長について、聞く"  target="*c2_3"  ]
[glink  color="black"  storage="ch1_3/scene2_4.ks"  size="24"  x="290"  width="700"  y="345"  text="営業に、さっきの報告の、続きを話す"  target="*c2_4"  ]
[s]

*c2_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
1か月で、ここまで成長するとは、立派だぜ！ 俺の指導が、効いたな！[p]
#おまえ
先輩の指導は、確かに、効きました。声の大きさ、込みで[p]

@jump target="*c2_end"

*c2_2
[cm]
[eval exp="f.t_douki += 1"]
;◆2を選んだ場合
#同期
ここまで来られたのは、お前のおかげだぜ[p]
#おまえ
こっちこそ。同期がいたから、続けられた[p]
#同期
電源コードは、踏むけどな！[p]
;（ツッコミ）
#おまえ
それは、直してほしい[p]

@jump target="*c2_end"

*c2_3
[cm]
[eval exp="f.t_leader += 1"]
;◆3を選んだ場合
#リーダー
1か月前より、ずっと落ち着いてきたね[p]
でも、まだまだ。慢心は、最大の敵だよ。……ちなみに、俺の最大の敵は、花粉だね[p]
#おまえ
（心に刻もう。前半だけ）[p]

@jump target="*c2_end"

*c2_4
[cm]
[eval exp="f.t_eigyo += 1"]
;◆4を選んだ場合
#営業
……原因。ネットワーク機器の、設定ミスだった[p]
……客には、こっちから、説明しておく[p]
#おまえ
ありがとうございます[p]
#営業
……次から、報告、忘れるな[p]
@jump target="*c2_end"

*c2_end

;=========================================
; 【自宅】（リザルト）
;=========================================
[call storage="system/home.ks"]

;=========================================
; 【第2章の章末：途中判定】
;=========================================
[fadeoutbgm time="1500"]
;※最初の途中判定。見極め回数・スキル（正解数）・信頼度の、合計点で判定する
;※基準の数値は、配点が決まってから決める（今は、仮）

;[判定の場面：翌朝・会議室（試用期間の終わり）]
[bg storage="bg_meeting_room.gif" time="500"]

#
6月の終わり。入社から、3か月が、経った。[p]
試用期間の、最終面談の日だ。[p]

;[場面：社長・リーダー・先輩が、並んでいる]

#社長
ふっ……座れ[p]
#おまえ
はい[p]
#社長
3か月間の成績を、見せてもらったぜ[p]

;▼分岐（合計点が、基準以上か、未満か）
[if exp="f.term_ok >= f.term_q * 0.6"]
;◆基準以上のとき（合格）
#社長
……ふっ。悪くない[p]
試用期間は、終わりだ。本採用だぜ[p]
#おまえ
ありがとうございます！[p]
#リーダー
よく頑張ったね。おkだよ[p]
#先輩
当然っス！ 俺の指導が、よかったんスよ！[p]
#社長
いいか、よく聞け……[p]
#先輩
……はいっス[p]
#おまえ
（続きは、やっぱりなかった。でも、少しだけ、認められた）[p]
#社長
次は、夏だ。気を抜くなよ。ミスをしたら……ふっ、わかってるな[p]
#おまえ
（何がわかってるのか、わからないけど）はい[p]
;→ 第3章 1日目へ

[else]
;◆基準未満のとき（バッドエンド：試用期間で不合格）
#社長
……残念だが[p]
#社長
確認が足りない。報連相も、不安定だ。……うちでは、使えないぜ[p]
#おまえ
そんな……[p]
#社長
試用期間は、ここまでだ。今日で、終わりだ[p]
#リーダー
おやおや……もう少しだったのにね[p]
#先輩
すまねェ、新人！ 俺の指導が、足りなかった！[p]
;（少しだけ、惜しそう）
#営業
……もう少し、報告できれば[p]
#同期
そんな……一緒に、頑張ってきたのによ[p]
#おまえ
……あの、一つだけ、いいですか[p]
#社長
なんだ[p]
#おまえ
自動ドアが、同期を、挟んだ時点で、もっと、不安になるべきでした[p]
#社長
……そこか？[p]
;※コメディ寄りの締め。主人公のツッコミで、重くならないように終える
;→ バッドエンド1「試用期間で不合格」を、エンド一覧に記録して、タイトルへ
@jump storage="ending/end06.ks"
[endif]

;次のファイルへ
;章の終わり
[eval exp="f.tr_chapter = '第2章'; f.tr_next = '第3章「バカ野郎は、一度だけ」'"]
[call storage="system/transition.ks" target="*chapter_end"]
;給料日
[eval exp="f.pay_date = '6月25日'"]
[call storage="system/payday.ks"]

@jump storage="ch1_3/scene3_1.ks"

