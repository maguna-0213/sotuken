;=========================================
; 第2章 1日目（5月11日）
; 「仕事の1日」の形：朝会 → チケット #0511・#0512（ネットワーク）→ 昼休み → #0513（監視の準備）→ 日報 → 終業後 → 自宅
; この日の問題：IPアドレス・DNS・ルーター・監視・ping・ログ
;   右上に「今の状況」（system/hud.ks）、チケットは system/ticket.ks、タスクは system/task.ks、日報は system/nippo.ks
;=========================================

*start
[cm]
[clearfix]
[start_keyconfig]
;章セレクトで、この章を選べるようにする
[eval exp="sf.reach_ch2 = true"]

;章の始まり：章ごとの判定のために、問題の数を数え直す
[eval exp="f.term_q = 0; f.term_ok = 0"]
[eval exp="f.tr_chapter = '第2章'; f.tr_title = 'AIは、100%を語る'; f.tr_date = '5月11日'; f.tr_skip = '～ 1か月後 ～'"]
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
あっという間に、1か月が過ぎた。[p]
5月。ゴールデンウィークが明けて、会社の空気も、少し、ゆるんでいる。[p]

;[bg storage="（オフィス（朝））" time="500"]
;[場面：会社の前]
[bg storage="bg_company_front.gif" time="500"]

#同期
なあ、聞いてくれよ！ 今朝、自動ドアに、1回も挟まれなかったぜ！[p]
;（ツッコミ）
#おまえ
1か月かかったのか[p]
#同期
いや、途中から挟まれてねェよ。でも、今朝は記念日だ！[p]
#おまえ
記念日にしないで[p]

;[場面：オフィスに入る]
[bg storage="bg_office.gif" time="500"]
;[場面：先輩が、気合いを入れて登場]

#先輩
おはよう、新人ども！ 今日からOJTだぜ！ 実戦形式の、練習試合だ！[p]
#おまえ
OJT……職場で、実際の仕事をしながら学ぶ、研修ですね[p]
#先輩
そのとおり！ 知ってるじゃないか！ 俺の指導が効いてるな！[p]
#おまえ
ネットで調べました[p]
#先輩
そこは、俺のアシストってことにしとけ！[p]

;[場面：リーダーが説明]

#リーダー
今月から、二人にも、監視当番の準備をしてもらうよ[p]
#同期
監視当番、っすか[p]
#リーダー
サーバやネットワークが、ちゃんと動いてるか見張る係だね。異変があったら、すぐ教えてくれればおkだよ[p]
#おまえ
責任が、重いです[p]
#リーダー
大丈夫。最初は先輩と一緒だから。安心して[p]

;[場面：営業が、ドアを開けて顔を出す]

#営業
……運用。客のシステム、ときどき、つながりにくい[p]
#先輩
それを見張るのが、監視当番だぜ！ 新人、練習の成果を見せてやれ！[p]
#営業
……そこの。信頼は、結果で稼げ[p]
#おまえ
（言い方は短いけど、頼られてる気がする）[p]

;[選択肢：1回目（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：リーダーの信頼度＋1
;選択肢3：同期の信頼度＋1
;※どれを選んでも、次の場面につながる
#
OJTの初日。まず、誰に話しかける？
;選択肢のボタンの間かくがそろっていなかったので、横に広げて1行にし、縦の間かくを75にそろえた
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="24"  x="60"  width="1040"  y="120"  text="先輩に、「監視の基本を教えてください」と頼む"  target="*c1_1"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="24"  x="60"  width="1040"  y="195"  text="リーダーに、「監視当番の心得を教えてください」と頼む"  target="*c1_2"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="24"  x="60"  width="1040"  y="270"  text="同期と、「一緒に頑張ろう」と声をかけ合う"  target="*c1_3"  ]
[s]

*c1_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
監視の基本は、キーパーと同じだぜ！ ボールから目を離すな！[p]
#おまえ
（わかりやすいような、わかりにくいような）[p]
@jump target="*c1_end"

*c1_2
[cm]
[eval exp="f.t_leader += 1"]
;◆2を選んだ場合
#リーダー
心得かい？ 慌てないこと。あと、昼は魚肉ソーセージ。これでおkだね[p]
#おまえ
（後半は、たぶん関係ない）[p]
@jump target="*c1_end"

*c1_3
[cm]
[eval exp="f.t_douki += 1"]
;◆3を選んだ場合
#同期
おう、一緒に頑張ろうぜ！ 大丈夫、オデに任せろ！[p]
#おまえ
（今日も、任されてしまった）[p]
;→ 次の場面へ
@jump target="*c1_end"

*c1_end

;――朝会：引き継ぎと、今日のチケット――
[eval exp="f.hud_time = '9:00'; f.hud_place = '朝会'"]
[call storage="system/hud.ks"]
#リーダー
じゃあ、朝会ね。夜の引き継ぎは「アラートなし」[p]
今日のお仕事は3件。新人は、先輩と一緒に、ネットワークと監視の準備だよ[p]
[eval exp="f.tk_total = 3"]
;=========================================
; 【業務前半】（問題5問）ネットワークの基礎
;=========================================
[eval exp="f.correct_am = 0"]
[eval exp="f.hud_time = '9:30'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：研修室]
[bg storage="bg_training_room.gif" time="500"]

#先輩
監視を始める前に、ネットワークの基本を確認するぜ！[p]
ネットワークは、パスの通り道だ。宛先がなければ、ボールは届かない！[p]
[eval exp="f.tk_no = '#0511'; f.tk_from = '営業部'; f.tk_title = 'お客さまのサイトが、ときどき開かない'"]
[call storage="system/ticket.ks" target="*in"]
#先輩
さっきの営業の話が、さっそくお仕事になったぜ！ まずは、ネットの基本からだ！[p]

;――学ぶ：IPアドレス――
#先輩
いいか、ネットにつながる機器には、全部「IPアドレス」っていう住所がある！[p]
インターネットで使う住所は、世界で1つだけ。勝手に決めたり、2台で同じ住所を使ったりは、できないぜ[p]
#リーダー
でも、壊れたサーバの住所を、新しいサーバに引っ越しさせるのは、おkなんだよ[p]
[eval exp="f.terms['IPアドレス'] = 'ネットにつながる機器の「住所」。インターネットで使う番号（グローバルIP）は、世界で1つだけ'; f.toast = '用語図鑑に「IPアドレス」を記録した'"]
[call storage="system/toast.ks"]

;Q1 IPアドレス／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q1】[r]
インターネットにサーバを接続するときに設定するIPアドレスに関する記述のうち、適切なものはどれか。ここで、設定するIPアドレスはグローバルIPアドレスである。
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="20"  x="60"  width="1040"  y="100"  text="IPアドレスは一度設定すると変更することができない。"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="20"  x="60"  width="1040"  y="153"  text="IPアドレスは他で使用されていなければ、許可を得ることなく自由に設定し、使用することができる。"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="20"  x="60"  width="1040"  y="206"  text="現在使用しているサーバと同じIPアドレスを他のサーバにも設定して、2台同時に使用することができる。"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="20"  x="60"  width="1040"  y="259"  text="サーバが故障して使用できなくなった場合、そのサーバで使用していたIPアドレスを、新しく購入したサーバに設定して利用することができる。"  target="*Q1_ok"  ]
[s]

*Q1_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
そのとおり！ 宛先がないと、パスは届かないぜ！[p]
#
【解説】グローバルIPアドレスは、インターネット上で1つだけの番号。同じ番号を2台で使ったり、勝手に決めたりはできないが、故障した機器の番号を、新しい機器に引き継ぐことはできる。[p]
@jump target="*Q1_end"

*Q1_ng
[cm]
[eval exp="f.wrong_today.push('IPアドレス')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
IPアドレスは、世界で1つだけの住所だ！ 勝手には決められないぜ！[p]
#
【解説】グローバルIPアドレスは、インターネット上で1つだけの番号。同じ番号を2台で使ったり、勝手に決めたりはできないが、故障した機器の番号を、新しい機器に引き継ぐことはできる。[p]
@jump target="*Q1_end"

*Q1_end

;――学ぶ：DNS――
#リーダー
住所は数字だから、人には覚えにくいよね。だから「www.〜」みたいな名前を使うんだ[p]
名前を聞いて、数字の住所を教えてくれるのが「DNS」。ネットの電話帳だね[p]
[eval exp="f.terms['DNS'] = '「www.〜」のような名前を、IPアドレスに変える仕組み。ネットの電話帳'; f.toast = '用語図鑑に「DNS」を記録した'"]
[call storage="system/toast.ks"]

;Q2 DNS／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q2】[r]
DNSの説明として、適切なものはどれか。
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="インターネット上で様々な情報検索を行うためのシステムである。"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="インターネットに接続された機器のホスト名とIPアドレスを対応させるシステムである。"  target="*Q2_ok"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="オンラインショッピングを安全に行うための個人認証システムである。"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="22"  x="60"  width="1040"  y="324"  text="メール配信のために個人のメールアドレスを管理するシステムである。"  target="*Q2_ng"  ]
[s]

*Q2_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
電話帳みたいな役割だな！ ナイスだぜ！[p]
#
【解説】DNSは、ホスト名（ドメイン名）とIPアドレスを結びつける仕組み。電話帳のような役割。[p]
@jump target="*Q2_end"

*Q2_ng
[cm]
[eval exp="f.wrong_today.push('DNS')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
名前から住所を引くのが、DNSだぜ！[p]
#
【解説】DNSは、ホスト名（ドメイン名）とIPアドレスを結びつける仕組み。電話帳のような役割。[p]
@jump target="*Q2_end"

*Q2_end
#先輩
住所と電話帳は、大丈夫そうだな。調べた結果を、営業に返しておくぜ！[p]
[call storage="system/ticket.ks" target="*close"]

;[場面転換：同期が、そわそわしている]

#同期
なあ……ルーターって、どれのことだ？[p]
#おまえ
あの、ランプがついてる箱[p]
#同期
あ、あれか。さっき、電源コード、踏んじまった[p]
#おまえ
えっ[p]
#先輩
ネットワークが、切れたぞ！[p]
;（ツッコミ）
#おまえ
やっぱり、機械が苦手だ[p]
;（落ち着いて電源を差し直す）
#リーダー
おやおや、すぐ直すね[p]
#同期
わりィ……[p]
;※同期の「機械が苦手」が、ネットワークの話題で、また出る。軽いトラブルのみ
[eval exp="f.tk_no = '#0512'; f.tk_from = '総務部'; f.tk_title = '社内のネットが、ぜんぶ切れた'"]
[call storage="system/ticket.ks" target="*in"]
#リーダー
おやおや、総務部から、さっそくお仕事だね。「ネットが、ぜんぶ切れた」って[p]

;――学ぶ：ルーター――
#先輩
ルーターは、ネットワークの司令塔だ！ データというボールを、どの道で運ぶか決めて[p]
社内のネットワークと、外のインターネットの間を、パスでつないでるんだぜ！[p]
[eval exp="f.terms['ルーター'] = 'ネットワークとネットワークの間で、データの通り道を選んで中継する機器'; f.toast = '用語図鑑に「ルーター」を記録した'"]
[call storage="system/toast.ks"]

;Q3 ルーター／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q3】[r]
ルータの機能の説明として、適切なものはどれか。
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="写真や絵、文字原稿などを光学的に読み込み、デジタルデータに変換する。"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="デジタル信号とアナログ信号の相互変換を行う。"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="データの通信経路を制御し、ネットワーク間を中継する。"  target="*Q3_ok"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="22"  x="60"  width="1040"  y="324"  text="ネットワークを利用してWebページのデータ蓄積や提供を行う。"  target="*Q3_ng"  ]
[s]

*Q3_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
ルーターは、ネットワークの司令塔だぜ！[p]
#
【解説】ルーターは、データを送る道すじを選んで、別のネットワークへ中継する機器。[p]
@jump target="*Q3_end"

*Q3_ng
[cm]
[eval exp="f.wrong_today.push('ルーター')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
違うネットワークをつなぐ、司令塔の役目だぜ！[p]
#
【解説】ルーターは、データを送る道すじを選んで、別のネットワークへ中継する機器。[p]
@jump target="*Q3_end"

*Q3_end
#リーダー
じゃあ、抜けたケーブルを、つなぎ直してくれる？ 色をそろえてね[p]
;タスク：ルーターまわりのケーブルを、つなぎ直す
[eval exp="f.task_type = 'wires'; f.task_who = 'leader'"]
[call storage="system/task.ks"]
#
ランプが、緑にもどった。社内のネットが、復活した。[p]
[call storage="system/ticket.ks" target="*close"]

;[場面：業務前半の終わり]

#先輩
前半は、ここまで！ 後半は、いよいよ監視の画面を見るぜ！[p]
#おまえ
画面を見るだけなら、いい気がしてきました[p]
#先輩
見るだけじゃないぞ！ 異変に気づく目を、養うんだぜ！[p]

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
ネットワークの基礎は、もう完璧だな！ ナイスだぜ！[p]
#営業
……そこの。午後の監視、こっちの客の件でもある。……頼んだ[p]
#おまえ
（営業さんに、本気で頼られてる）[p]

[elsif exp="f.correct_am >= 2"]
;◆2問正解のとき
#先輩
いい調子だぜ！ 後半も、集中していくぞ！[p]

[else]
;◆1問以下のとき
#先輩
ドンマイだぜ！ 住所の話は、慣れるまでややこしい！[p]
#先輩
後半に、画面を見ながら、もう一度覚えれば大丈夫だぜ！[p]
[endif]

;[場面：社長が、通りがかる]

#社長
ふっ……監視当番の準備を、始めたそうだな[p]
#おまえ
はい[p]
#社長
サーバが落ちたら、うちの売上も落ちるぜ……見逃すなよ[p]
#おまえ
責任重大ですね……[p]
;（立ち去る）
#社長
いいか、よく聞け……責任は、結果で示せ[p]
#同期
なあ、あの人、いつも何考えてるか、わかんねェよな[p]
#おまえ
でも、嫌いにはなれない[p]
#同期
オデも同感だぜ[p]
#同期
なあ、また、コーヒーがお湯になっちまうんだ……代わりに、入れてくれねェか？[p]
;タスク：同期の代わりに、コーヒーを入れる
[eval exp="f.task_type = 'coffee'; f.task_who = 'douki'"]
[call storage="system/task.ks"]

;=========================================
; 【業務後半】（問題5問）監視の基礎
;=========================================
[eval exp="f.hud_time = '13:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：午後・監視画面の前]
[bg storage="bg_monitor.gif" time="500"]

#先輩
これが、監視の画面だぜ。ここに、サーバの状態が表示される[p]
緑は正常、黄色はイエローカード、赤はレッドカードだ！[p]
#おまえ
信号みたいですね[p]
#先輩
そのとおり！ レッドが出たら、止まって考えろ！[p]
[eval exp="f.tk_no = '#0513'; f.tk_from = 'リーダー'; f.tk_title = '監視当番の準備（監視画面の見方）'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：監視――
#リーダー
監視の目的は、ひとつ。「おかしくなったら、すぐ気づく」こと[r]早く気づけば、被害は小さくて済むんだ[p]
[eval exp="f.terms['監視'] = 'サーバやネットワークが、正しく動いているかを見張ること。異常を早く見つけて、被害を小さくする'; f.toast = '用語図鑑に「監視」を記録した'"]
[call storage="system/toast.ks"]

;Q4 監視の目的／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q4】[r]
サーバの監視をする、一番の目的は？
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="画面を、眺めて楽しむ"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="異常を早めに見つけて、被害を小さくする"  target="*Q4_ok"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="社長に、報告のネタを作る"  target="*Q4_ng"  ]
[s]

*Q4_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#先輩
異常は、早く見つけるほど、被害が小さいぜ！[p]
@jump target="*Q4_end"

*Q4_ng
[cm]
[eval exp="f.wrong_today.push('監視')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
監視は、遊びじゃない！ 早く見つけて、早く対応するんだぜ！[p]
@jump target="*Q4_end"

*Q4_end

;――学ぶ：ping――
#先輩
つながってるか分からないときは「ping」だ！[p]
相手に「おーい！」って声をかけて、返事が返ってくれば、つながってるってことだぜ！[p]
[eval exp="f.terms['ping'] = '相手の機器と通信できるかを確かめるコマンド。「おーい」と声をかけて、返事を待つ'; f.toast = '用語図鑑に「ping」を記録した'"]
[call storage="system/toast.ks"]

;Q5 ping／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q5】[r]
相手の機器と、通信できるかを確かめるコマンドは？
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="ls"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="ping"  target="*Q5_ok"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="cd"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="22"  x="60"  width="1040"  y="324"  text="mkdir"  target="*Q5_ng"  ]
[s]

*Q5_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#先輩
ピンと来たな！ 通信確認の基本だぜ！[p]
#
【解説】pingは、相手に小さな信号を送って、返事があるかを確かめる。[p]
@jump target="*Q5_end"

*Q5_ng
[cm]
[eval exp="f.wrong_today.push('ping')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
ping は、ネットワークへの呼びかけだぜ！[p]
#
【解説】pingは、相手に小さな信号を送って、返事があるかを確かめる。[p]
@jump target="*Q5_end"

*Q5_end
;[場面転換：同期が、赤いランプに気づく]

#同期
なあ……この画面、赤くなってるぞ[p]
#おまえ
赤は、危険……本当だ[p]
#先輩
どれどれ。……なんだ、ただのテスト用のサーバだぜ[p]
#同期
よかったァ……[p]
#先輩
ただし、赤いのは赤いのだ！ 報告は、必ずしろよ！[p]
;※今日は軽い練習。本格的なアラートは、2日目

;――学ぶ：ログ――
#リーダー
サーバは、いつ・何をしたかを、ぜんぶ日記みたいに書き残してるんだ[p]
それを「ログ」っていうよ。何か起きたとき、最初に読む手がかりだね[p]
[eval exp="f.terms['ログ'] = 'サーバやソフトが、いつ・何をしたかの記録。障害のときの手がかりになる'; f.toast = '用語図鑑に「ログ」を記録した'"]
[call storage="system/toast.ks"]

;Q6 ログ／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;※ログは、第3章で「全部消せば直る」と、AIが危ない提案をする伏線
#
【Q6】[r]
サーバの動きの記録を、何という？
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="ログ"  target="*Q6_ok"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="アイコン"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="キャッシュ"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="22"  x="60"  width="1040"  y="324"  text="ショートカット"  target="*Q6_ng"  ]
[s]

*Q6_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#先輩
ログは、サーバの日記だぜ！[p]
#
【解説】ログは、サーバやソフトの動きを、時間とともに記録したもの。原因を調べる手がかりになる。[p]
@jump target="*Q6_end"

*Q6_ng
[cm]
[eval exp="f.wrong_today.push('ログ')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
ログは、サーバの日記帳だぜ！[p]
#
【解説】ログは、サーバやソフトの動きを、時間とともに記録したもの。原因を調べる手がかりになる。[p]
@jump target="*Q6_end"

*Q6_end
#先輩
最後は、ログ読みの練習だ！ ERROR の行を、見つけ出せ！[p]
;タスク：練習用のログから、ERROR の行を探す
[eval exp="f.task_type = 'log'; f.task_who = 'senpai'"]
[call storage="system/task.ks"]
;お仕事の結果をメモ（次の日の監視当番で、先輩のセリフが変わる：scene2_2）
[eval exp="f.tc = f.tc || {}; f.tc.log_practice = f.task_last.clean"]
[call storage="system/ticket.ks" target="*close"]

;[場面：業務後半の終わり]

#先輩
試合終了だ！ 初めての監視画面、よく見たな！[p]
#リーダー
お疲れさま。明日は、いよいよ監視当番のデビューだね[p]
#おまえ
えっ、もうですか[p]
#リーダー
大丈夫。先輩と一緒だから[p]
#先輩
任せてくださいっス！ 新人、俺がそばにいるぜ！[p]
#おまえ
（それが一番、不安かもしれない）[p]

;=========================================
; 【日報】今日やったことをまとめて、提出する
;=========================================
[eval exp="f.hud_time = '17:30'; f.hud_place = '日報'"]
[call storage="system/hud.ks"]
[call storage="system/nippo.ks"]
[if exp="f.day_rate >= 0.8"]
#リーダー
初日から、3件とも完了だね。明日の監視当番も、安心して任せられるよ[p]
[elsif exp="f.day_rate >= 0.5"]
#先輩
いい日報だ！ 見直す用語は、今夜のうちに、机で確認しとけよ！[p]
[else]
#リーダー
ネットワークは、最初はみんな、ややこしいよ。今夜、用語図鑑で、ゆっくり見直そうね[p]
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
OJTの初日が終わった。画面の赤と緑が、まだ、目に残っている。[p]

;[選択肢：終業後（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：同期の信頼度＋1
;選択肢3：リーダーの信頼度＋1
;選択肢4：営業の信頼度＋1
#
今日の夕方、誰と過ごす？
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="24"  x="290"  width="700"  y="120"  text="先輩と、明日の監視当番の、予行練習をする"  target="*c2_1"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="24"  x="290"  width="700"  y="195"  text="同期と、今日覚えた用語を、整理する"  target="*c2_2"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="24"  x="290"  width="700"  y="270"  text="リーダーに、監視当番の、心構えを聞く"  target="*c2_3"  ]
[glink  color="black"  storage="ch1_3/scene2_1.ks"  size="24"  x="290"  width="700"  y="345"  text="営業に、お客様のシステムの、困りごとを聞く"  target="*c2_4"  ]
[s]

*c2_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
やる気があるな！ 明日の本番に、備えるぜ！[p]
#おまえ
（予行練習なのに、すごく声が大きい）[p]

@jump target="*c2_end"

*c2_2
[cm]
[eval exp="f.t_douki += 1"]
;◆2を選んだ場合
#同期
IPアドレスは住所、DNSは電話帳。覚えたぜ！[p]
#おまえ
その覚え方、わかりやすい[p]
#同期
お前も、先輩みたいなたとえが、できるじゃねェか[p]
#おまえ
先輩のたとえは、全部サッカーだよ[p]

@jump target="*c2_end"

*c2_3
[cm]
[eval exp="f.t_leader += 1"]
;◆3を選んだ場合
#リーダー
監視当番は、慌てないのが一番だね[p]
焦ったら、深呼吸。それでも焦ったら、俺に電話して。おkだよ[p]
#おまえ
（頼もしい）[p]

@jump target="*c2_end"

*c2_4
[cm]
[eval exp="f.t_eigyo += 1"]
;◆4を選んだ場合
#営業
……客。昨日の夜、サイトが見られなかったらしい[p]
……原因。わかったら、すぐ、こっちに[p]
#おまえ
はい。調べます[p]
#営業
……頼りにしてる。……仕事の話だ[p]
@jump target="*c2_end"

*c2_end

;=========================================
; 【自宅】（リザルト）
;=========================================
[call storage="system/home.ks"]

;次のファイルへ
@jump storage="ch1_3/scene2_2.ks"
