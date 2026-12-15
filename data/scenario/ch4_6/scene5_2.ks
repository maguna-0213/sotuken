;=========================================
; 第5章 2日目（11月10日）
; 「仕事の1日」の形：朝会 → チケット #1116（毎朝の手作業を自動化）→ 昼休み → #1117（AIの自動化スクリプト）→ 日報 → 終業後 → お金のイベント → 自宅
; この日の問題：シェルスクリプト・cron・テスト環境・AIの答えの確認・cronの時刻指定・機密情報
;   右上に「今の状況」（system/hud.ks）、チケットは system/ticket.ks、タスクは system/task.ks、日報は system/nippo.ks
;=========================================

*start
[cm]
[clearfix]
[start_keyconfig]

;日の始まりの演出
[eval exp="f.tr_date = '11月10日'; f.tr_skip = ''"]
[call storage="system/transition.ks" target="*day"]

;=========================================
; 【朝】
;=========================================
[eval exp="f.hud_time = '8:50'; f.hud_place = '出社'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_walk.mp3" restart="false"]

;[bg storage="（オフィス（朝））" time="500"]
;[場面：会社の前（秋）]
[bg storage="bg_company_front_autumn.gif" time="500"]

#
第5章 2日目。今日は、ドアが、ちゃんと、開いた。[p]
#同期
ドアが、直ってるぜ……[p]
#おまえ
直ったのに、残念そうだね[p]
#同期
挟まれない毎日に、まだ慣れなくてよ[p]
;（ツッコミ）
#おまえ
慣れて[p]

;[場面：オフィスに入る]
[bg storage="bg_office.gif" time="500"]
;[場面：先輩が、気合い十分で、登場]

#先輩
おはよう、新人！ 今日は、自動化だぜ！[p]
#おまえ
自動化、ですか[p]
#先輩
そうだ！ 毎日同じ作業を、機械に任せる！ 全自動だぜ！[p]
俺は、全力でサボるぜ！[p]
;（ツッコミ）
#おまえ
サボる宣言は、まずいです[p]
#リーダー
先輩の言う『サボる』は、人の作業を減らして、人が判断に集中する、って意味だね[p]
#先輩
そう、それっス！[p]
#リーダー
……たぶんね[p]
#先輩
たぶん、は言わないでほしいっス！[p]

;[場面：営業が、顔を出す]

#営業
……運用。毎朝のサーバの状態報告。自動で、メールにできないか[p]
#先輩
いい提案だぜ！ 今日の自動化のテーマにしよう！[p]
#営業
……頼む。……間違った情報は、送るな[p]
#おまえ
確認します[p]
#営業
……ああ。それが、一番大事[p]

;[選択肢：1回目（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：営業の信頼度＋1
;選択肢3：同期の信頼度＋1
;※どれを選んでも、次の場面につながる
#
自動化に取り組む前に、誰と話す？
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="24"  x="290"  width="700"  y="120"  text="先輩に、自動化の進め方を、聞く"  target="*c1_1"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="24"  x="290"  width="700"  y="195"  text="営業に、報告メールで、何を、知りたいかを、聞く"  target="*c1_2"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="24"  x="290"  width="700"  y="270"  text="同期に、「一緒に、やってみない？」と、誘う"  target="*c1_3"  ]
[s]

*c1_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
進め方か！ まずは、ゴールを決める！ 何を自動にしたいか、だぜ！[p]
#おまえ
（今日は、珍しく本当にゴールの話だ）[p]
@jump target="*c1_end"

*c1_2
[cm]
[eval exp="f.t_eigyo += 1"]
;◆2を選んだ場合
#営業
……知りたいのは、異常の有無。……それだけ[p]
#おまえ
（要件まで短い）[p]
@jump target="*c1_end"

*c1_3
[cm]
[eval exp="f.t_douki += 1"]
;◆3を選んだ場合
#同期
おう、やるぜ！ 自動化なら、機械に触る回数が減るから、オデ向きだ！[p]
#おまえ
（その考え方は、ちょっと正しい）[p]
;→ 次の場面へ
@jump target="*c1_end"

*c1_end

;――朝会：引き継ぎと、今日のチケット――
[eval exp="f.hud_time = '9:00'; f.hud_place = '朝会'"]
[call storage="system/hud.ks"]
#リーダー
朝会ね。引き継ぎは「アラートなし」。今日のお仕事は2件[p]
#先輩
今日は、自動化だ！ 毎朝の面倒な作業を、全部ロボットにやらせるぜ！[p]
[eval exp="f.tk_total = 2"]
;=========================================
; 【業務前半】（問題5問）シェルスクリプトとcron
;=========================================
[eval exp="f.correct_am = 0"]
[eval exp="f.hud_time = '9:30'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：会議室。先輩が、ホワイトボードに、書く]
[bg storage="bg_meeting_room.gif" time="500"]

#先輩
いいか！ 自動化の基本は、2つだぜ！[p]
1つ目は、シェルスクリプト。コマンドを、まとめて書いたファイル。セットプレーの作戦表だ！[p]
2つ目は、cron。決まった時間に、自動で実行する仕組み。試合のキックオフ時刻だぜ！[p]
[eval exp="f.tk_no = '#1116'; f.tk_from = '先輩'; f.tk_title = '毎朝の手作業を、自動化する'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：シェルスクリプト――
#先輩
毎朝、同じコマンドを10回打ってるだろ！ それ、1枚の作戦ボードに書いておけ！[p]
コマンドを順番に書いたファイルを「シェルスクリプト」っていう。1回動かせば、全部やってくれるぜ！[p]
[eval exp="f.terms['シェルスクリプト'] = 'コマンドを順番に書き並べたファイル。同じ作業を、まとめて自動で実行できる'; f.toast = '用語図鑑に「シェルスクリプト」を記録した'"]
[call storage="system/toast.ks"]

;Q1 シェルスクリプト／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q1】[r]
複数のコマンドを、1つのファイルに、まとめて書いて、実行できるようにしたものを、何という？
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="スクリーンショット"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="スプレッドシート"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="シェルスクリプト"  target="*Q1_ok"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="324"  text="ショートカット"  target="*Q1_ng"  ]
[s]

*Q1_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
コマンドの、セットプレーだぜ！[p]
#
【解説】シェルスクリプトは、コマンドを、順番に書き並べたファイル。同じ作業を、まとめて、自動で実行できる。[p]
@jump target="*Q1_end"

*Q1_ng
[cm]
[eval exp="f.wrong_today.push('シェルスクリプト')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
コマンドを、まとめて書く。それが、シェルスクリプトだぜ！[p]
#
【解説】シェルスクリプトは、コマンドを、順番に書き並べたファイル。同じ作業を、まとめて、自動で実行できる。[p]
@jump target="*Q1_end"

*Q1_end

;――学ぶ：cron――
#リーダー
じゃあ、それを毎朝3時に、自動で動かしたいときは？[p]
目覚まし時計みたいに、時刻を決めて実行してくれる仕組みが「cron（クーロン）」だよ[p]
[eval exp="f.terms['cron'] = '決まった時刻に、決まったコマンドやスクリプトを自動で実行するLinuxの仕組み'; f.toast = '用語図鑑に「cron」を記録した'"]
[call storage="system/toast.ks"]

;Q2 cron／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q2】[r]
決まった時刻に、決まった作業を、自動で実行する、仕組みは？
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="clock（クロック）"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="cry（クライ）"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="curl（カール）"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="324"  text="cron（クーロン）"  target="*Q2_ok"  ]
[s]

*Q2_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
時間に、正確な仕組みだな！[p]
#
【解説】cron は、Linuxで、指定した時刻に、コマンドやスクリプトを、自動実行する仕組み。[p]
@jump target="*Q2_end"

*Q2_ng
[cm]
[eval exp="f.wrong_today.push('cron')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
cron は、定期実行の基本だぜ！[p]
#
【解説】cron は、Linuxで、指定した時刻に、コマンドやスクリプトを、自動実行する仕組み。[p]
@jump target="*Q2_end"

*Q2_end

;――学ぶ：テスト環境――
#先輩
新しい作戦は、いきなり本番の試合で使うな！ まずは練習試合だ！[p]
#リーダー
本番とは別の「テスト環境」で、ちゃんと動くか確かめてから、本番に入れるんだよ[p]
[eval exp="f.terms['テスト環境'] = '本番とは別の、試すための環境。作ったものは、まずここで動きを確かめる'; f.toast = '用語図鑑に「テスト環境」を記録した'"]
[call storage="system/toast.ks"]

;Q3 テスト環境／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q3】[r]
作成した、自動化スクリプトを、本番で、使う前に、すべきことは？
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="テスト環境で、動作を確認してから、本番に適用する"  target="*Q3_ok"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="いきなり、本番で、実行する"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="夜中に、こっそり、実行する"  target="*Q3_ng"  ]
[s]

*Q3_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
それが、鉄則だぜ！[p]
@jump target="*Q3_end"

*Q3_ng
[cm]
[eval exp="f.wrong_today.push('テスト環境')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
自動化は、間違いも自動で実行されるんだ！ 練習試合（テスト）が、必要だぜ！[p]
@jump target="*Q3_end"

*Q3_end
#先輩
テスト環境のフォルダを片付けるぞ！ 新しいのは残して、古いのはゴミ箱だ！[p]
;タスク：ファイルを new_project か、ゴミ箱へ
[eval exp="f.task_type = 'files'; f.task_who = 'senpai'"]
[call storage="system/task.ks"]
;お仕事の結果をメモ（午後、AIが謝ったあとの、先輩のセリフが変わる）
[eval exp="f.tc = f.tc || {}; f.tc.folders = f.task_last.clean"]
[call storage="system/ticket.ks" target="*close"]

;[場面：業務前半の終わり]

#先輩
前半は、ここまで！ ハーフタイムだぜ！[p]
後半は、本番のスクリプト作りだ！ AIも使うぜ！[p]
#おまえ
AIを、使うんですか[p]
#先輩
使う！ ただし、確認が必須だぜ！[p]
#おまえ
当然です[p]

;=========================================
; 【昼休み】（先輩の評価）
;=========================================
[eval exp="f.hud_time = '12:00'; f.hud_place = '昼休み'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_easygoing.mp3" restart="false"]

;[場面：給湯室]
[bg storage="bg_kitchenette.gif" time="500"]

#先輩
前半の成績、見せてみろ！[p]

;▼分岐（午前の正解数 f.correct_am で切り替え）
[if exp="f.correct_am >= 3"]
;◆3問とも正解のとき
#先輩
完璧だぜ！ 後半は、自動化の本番だ！[p]

[elsif exp="f.correct_am >= 2"]
;◆2問正解のとき
#先輩
いい調子だぜ！ 後半も、頑張れ！[p]

[else]
;◆1問以下のとき
#先輩
ドンマイだ！ cron の時刻指定は、難しいからな！ 後半に、取り返すぞ！[p]
[endif]

;[場面：同期との会話]

#同期
なあ、見てくれよ！[p]
#おまえ
どうしたの[p]
#同期
プリンタの紙詰まり、直せたぜ！[p]
#おまえ
えっ、本当に[p]
#同期
ちゃんと電源を切って、ゆっくり、紙を引き抜いたんだ[p]
#おまえ
すごい！[p]
#同期
でも、そのあと、プリンタが動かなくなった[p]
#おまえ
どうして[p]
#同期
電源を、入れ直すのを、忘れてた[p]
;（ツッコミ）
#おまえ
それは、機械が、苦手とは、関係ない[p]
#同期
……そうだった[p]
;※同期の機械嫌いを、少しずつ克服している描写
#同期
コーヒーも、自動化できねェかな……。今日も頼むぜ！[p]
;タスク：同期のために、コーヒーを入れる
[eval exp="f.task_type = 'coffee'; f.task_who = 'douki'"]
[call storage="system/task.ks"]

;=========================================
; 【業務後半】（問題5問）AIが作った自動化スクリプト
;=========================================
[eval exp="f.hud_time = '13:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：午後・小会議室。テレビの画面にAIが、現れる]
[bg storage="bg_meeting_small.gif" time="500"]

#AI
こんにちは！ ……あの、今日は、静かに、お手伝いします[p]
#先輩
お、AIが、謙虚になったな[p]
#AI
前回の、反省です。私の回答の正確さは、……99%です[p]
;（ツッコミ）
#おまえ
0%から、また、回復してる[p]
#AI
では、自動化スクリプトを、お作りします。毎日、古いログを、削除する、スクリプトです[p]

;[場面：AIが、スクリプトを、画面に表示する]

完成しました！ 内容は、こうです！[p]
#画面
設定時刻：* * * * *（毎分）[p]
処理内容：30日より古い、ログファイルを、削除する[p]
コマンド：find /var/log -mtime +0 -delete[p]
#AI
これで、100%、完璧です！[p]
#先輩
おお、すごい！ 速いな！[p]
#同期
ちょっと待て。見た目は、それっぽいけどよ[p]
#おまえ
…………[p]
（……ん？ 何か、おかしい）[p]
（毎分？ 毎日じゃ、なかったっけ）[p]
（30日より古い、って言ってるのに、+0……？）[p]

[eval exp="f.tk_no = '#1117'; f.tk_from = 'AI'; f.tk_title = '自動化スクリプトを、作りました（正確さ100%）'"]
[call storage="system/ticket.ks" target="*in"]
[eval exp="f.terms['AIの答えの確認'] = 'AIは、自信満々にまちがえることがある。使う前に、人が正しいか確かめる'; f.toast = '用語図鑑に「AIの答えの確認」を記録した'"]
[call storage="system/toast.ks"]

;Q4 AI提案の見極め（検証イベント）／2択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;選択肢2（f.ai_ok＋1）
;※不正解でも、同期が、止めてくれる。ただし、f.ai_ok は、増えない
#
【Q4】[r]
AIが作った、自動化スクリプトを、どう扱う？
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="そのまま、本番で、実行する"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="内容を、確認して、おかしい点を、直してから使う"  target="*Q4_ok"  ]
[s]

*Q4_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.ai_ok += 1"]
#
【正解！】[l][r]
#おまえ
待ってください。確認させてください[p]
#先輩
お、新人が、止めたぜ！ ナイスディフェンスだ！[p]
@jump target="*Q4_end"

*Q4_ng
[cm]
[eval exp="f.wrong_today.push('AIの答えの確認')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#同期
ちょっと待て！ 本当に、大丈夫か？[p]
#おまえ
（……やっぱり、確認、しなきゃ）[p]
@jump target="*Q4_end"

*Q4_end

;――学ぶ：cronの時刻指定――
#リーダー
cronの時刻は「分、時、日、月、曜日」の順番に書くんだ[p]
全部「*」だと、毎分ずっと動いちゃう。消すファイルの日数も、よく見てね[p]
[eval exp="f.terms['cronの時刻指定'] = 'cronは「分 時 日 月 曜日」の順に書く。「* * * * *」は毎分実行になる'; f.toast = '用語図鑑に「cronの時刻指定」を記録した'"]
[call storage="system/toast.ks"]

;Q5 スクリプトの誤りの特定／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;※Q5で、「毎分」の指定を、習っていた。ここで、知識が、つながる
#
【Q5】[r]
AIのスクリプトの、おかしい点は、どこ？
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="何も、おかしい点は、ない"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="設定時刻が「毎分」になっていて、削除対象の日数が「+0」（ほぼ全部）になっている"  target="*Q5_ok"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="コマンドが、日本語で、書かれていない"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="324"  text="ファイル名が、長すぎる"  target="*Q5_ng"  ]
[s]

*Q5_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#おまえ
毎分、実行されて、しかも、ほとんどの、ログが、消える。大変なことに、なる！[p]
#先輩
…………[p]
新人！ お前、本当に成長したな！[p]
#
【解説】「* * * * *」は、毎分、実行される。「-mtime +0」は、1日以上前のファイルが、すべて、対象になる。30日以上前なら、「+30」。[p]
@jump target="*Q5_end"

*Q5_ng
[cm]
[eval exp="f.wrong_today.push('cronの時刻指定')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
待て、新人。もう一度、よく見てみろ[p]
#おまえ
……あ、「毎分」と「+0」が、おかしい[p]
#
【解説】「* * * * *」は、毎分、実行される。「-mtime +0」は、1日以上前のファイルが、すべて、対象になる。30日以上前なら、「+30」。[p]
@jump target="*Q5_end"

*Q5_end
#先輩
テスト環境で、試しに動かしたログを見ろ！ おかしなところを探せ！[p]
;タスク：テストのログから、ERROR の行を探す
[eval exp="f.task_type = 'log'; f.task_who = 'senpai'"]
[call storage="system/task.ks"]
;[場面：AIが、あわてて、謝る]

#AI
ご指摘、ありがとうございます！ 本当に、毎分、実行して、ほとんど、消えるところでした！[p]
#おまえ
それは、本当に、まずかった[p]
#AI
私の回答は、……100%、間違っていました[p]
#おまえ
今度は、正直だな[p]
#先輩
正直なのは、いいことだぜ！[p]
;▼お仕事の結果で変わる：この日の午前に、テスト環境のフォルダ片付けをミスなしでできたか
[if exp="(f.tc || {}).folders === true"]
午前のフォルダ片付け、新人は、1個もまちがえなかったのにな！ 確かめながらやれば、消しすぎることは、ないんだぜ！[p]
#おまえ
（ひとつずつ、確かめただけです）[p]
[elsif exp="(f.tc || {}).folders === false"]
まあ、午前のフォルダ片付けは、新人も、手こずってたけどな！ 人もAIも、確かめるのが、いちばん大事だぜ！[p]
#おまえ
（……耳が痛い）[p]
[endif]

;――学ぶ：機密情報――
#営業
……客の個人情報、取引の条件。……漏れたら、会社が傾く[p]
……そういう情報には、名前がある。……扱いは、いちばん慎重に[p]
[eval exp="f.terms['機密情報'] = '漏れると会社に大きな損害を与える情報。顧客の個人情報や取引条件など。アクセス制限や暗号化で守る'; f.toast = '用語図鑑に「機密情報」を記録した'"]
[call storage="system/toast.ks"]

;Q6 情報の分類／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q6】[r]
顧客の、個人情報や、取引条件など、外部に、漏れると、会社に大きな損害を与える情報を、何という？
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="機密情報"  target="*Q6_ok"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="趣味情報"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="広告情報"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="22"  x="60"  width="1040"  y="324"  text="公開情報"  target="*Q6_ng"  ]
[s]

*Q6_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#先輩
情報にも、守りの優先順位があるんだぜ！[p]
#
【解説】機密情報は、漏えいすると、会社に損害を与える情報。扱いには、アクセス制限や、暗号化などの、対策が必要。[p]
@jump target="*Q6_end"

*Q6_ng
[cm]
[eval exp="f.wrong_today.push('機密情報')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
外に出ると、まずい情報が、機密情報だぜ！[p]
#
【解説】機密情報は、漏えいすると、会社に損害を与える情報。扱いには、アクセス制限や、暗号化などの、対策が必要。[p]
@jump target="*Q6_end"

*Q6_end
[call storage="system/ticket.ks" target="*close"]

;[場面：正しいスクリプトが、完成する]

#おまえ
修正しました。毎日、午前3時に、30日より古い、ログだけを、削除する設定です[p]
#画面
設定時刻：0 3 * * *[p]
処理内容：30日より古い、ログファイルだけを、削除する[p]
コマンド：find /var/log -mtime +30 -delete[p]
#先輩
完璧だぜ！ これを、テスト環境で確かめよう！[p]
#おまえ
はい[p]
;[効果音：実行成功の音]
[playse storage="se_pikon.mp3"]
#同期
成功したぜ！ ウオォォォッ！[p]
;（ドアから顔を出して）
#営業
……報告メール。どうなった[p]
#おまえ
今、完成しました。明日の朝から、自動で、送ります[p]
#営業
……速い。……確認は[p]
#おまえ
はい。テスト環境で[p]
#営業
……よし。それなら、いい[p]

;=========================================
; 【日報】今日やったことをまとめて、提出する
;=========================================
[eval exp="f.hud_time = '17:30'; f.hud_place = '日報'"]
[call storage="system/hud.ks"]
[call storage="system/nippo.ks"]
[if exp="f.day_rate >= 0.8"]
#先輩
自動化、大成功だ！ AIのスクリプトのミスも、見つけたな！[p]
[elsif exp="f.day_rate >= 0.5"]
#リーダー
自動化は、便利なぶん、まちがいも一瞬で広がるんだ。確認、大事だね[p]
[else]
#リーダー
cronの書き方は、ややこしいよね。机で、もう一回見ておこう[p]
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
今日は、自動化の、勉強の日だった。[p]
便利になる、と、危なくなる、は、紙一重だ。[p]

;[選択肢：終業後（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：同期の信頼度＋1
;選択肢3：リーダーの信頼度＋1
;選択肢4：営業の信頼度＋1
#
今日の夕方、誰と過ごす？
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="24"  x="290"  width="700"  y="120"  text="先輩と、スクリプトの、改善案を、考える"  target="*c2_1"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="24"  x="290"  width="700"  y="195"  text="同期と、紙詰まりの、練習を、続ける"  target="*c2_2"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="24"  x="290"  width="700"  y="270"  text="リーダーに、自動化の、注意点を、聞く"  target="*c2_3"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="24"  x="290"  width="700"  y="345"  text="営業に、報告メールの、文面を、相談する"  target="*c2_4"  ]
[s]

*c2_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
自動化は、全力でサボるための道具だぜ！[p]
#おまえ
サボる、じゃなくて、判断に、集中するための、道具です[p]
#先輩
そう、それっス！ ……じゃなくて、それだ！[p]

@jump target="*c2_end"

*c2_2
[cm]
[eval exp="f.t_douki += 1"]
;◆2を選んだ場合
#同期
今度は、電源の入れ直しを、忘れねェぜ[p]
#おまえ
それが、第一歩だね[p]
#同期
第一歩でつまずくのが、得意なんだよ[p]
;（ツッコミ）
#おまえ
得意に、しないで[p]

@jump target="*c2_end"

*c2_3
[cm]
[eval exp="f.t_leader += 1"]
;◆3を選んだ場合
#リーダー
自動化は、便利だよ。でも、間違いも、自動で広がるんだ[p]
だから、実行前の確認が、とても大事なんだね。おkかな[p]
#おまえ
肝に、銘じます[p]

@jump target="*c2_end"

*c2_4
[cm]
[eval exp="f.t_eigyo += 1"]
;◆4を選んだ場合
#営業
……報告メールは、短く。結論が、先[p]
……数字は、必ず確認[p]
#おまえ
はい[p]
#営業
……最近、お前の報告は、読みやすい[p]
#おまえ
（営業さんから、さりげない、褒め言葉）[p]
@jump target="*c2_end"

*c2_end

;=========================================
; 【自宅】（リザルト）
;=========================================
;お金のイベント（第5章）：「AIで、かんたん副業」のもうけ話
[call storage="system/hud.ks" target="*hide"]
[bg storage="bg_home_night.gif" time="500"]
#
SNSを見ていると、広告が流れてきた。[p]
#スマホ
【限定公開】AIが、自動でお金を増やす！ 月30万円かんたん副業。今なら、ノウハウとツールが、たったの5万円！[p]
#おまえ
（AIが、自動で……今日、自動化したばかりだし……）[p]
#
どうする？
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="24"  x="290"  width="700"  y="150"  text="5万円を払って、ツールを買う"  target="*scam_pay"  ]
[glink  color="black"  storage="ch4_6/scene5_2.ks"  size="24"  x="290"  width="700"  y="230"  text="うますぎる話なので、買わない"  target="*scam_close"  ]
[s]

*scam_pay
[cm]
#
5万円を払うと、PDFが1枚と、よくわからないツールが届いた。[p]
ツールを動かしても、お金は1円も増えなかった。連絡先のアドレスは、もう使われていなかった。[p]
[playse storage="se_wrong.mp3"]
[eval exp="f.money = Math.max(0, f.money - 50000); f.wrong_today.push('もうけ話の詐欺'); f.toast = '所持金が 50,000円 減った……'"]
[call storage="system/toast.ks"]
#おまえ
（AIの「100%」と同じだ。確かめないで、信じちゃった……）[p]
@jump target="*scam_end"

*scam_close
[cm]
#おまえ
（「かんたん」「必ず」「今だけ」。……AIの「100%」と、同じにおいがする）[p]
#
広告を、そっと閉じた。[p]
[playse storage="se_correct.mp3"]
[eval exp="f.toast = 'もうけ話の詐欺を、見抜いた！'"]
[call storage="system/toast.ks"]

*scam_end
[eval exp="f.terms['もうけ話の詐欺'] = '「かんたん」「必ずもうかる」「今だけ」とあおって、高いノウハウやツールを買わせる手口'"]
[call storage="system/home.ks"]

;次のファイルへ
@jump storage="ch4_6/scene5_3.ks"
