;=========================================
; 第3章 3日目（7月8日）
; 「仕事の1日」の形：朝会 → チケット #0714（退職者のアカウント）→ 昼休み → #0715（障害報告書と振り返り）→ 日報 → 終業後 → 自宅
; この日の問題：アクセス制御・最小権限の原則・パスワード管理・AIの答えの確認・再発防止・ポストモーテム
;   右上に「今の状況」（system/hud.ks）、チケットは system/ticket.ks、タスクは system/task.ks、日報は system/nippo.ks
;=========================================

*start
[cm]
[clearfix]
[start_keyconfig]

;日の始まりの演出
[eval exp="f.tr_date = '7月8日'; f.tr_skip = ''"]
[call storage="system/transition.ks" target="*day"]

;=========================================
; 【朝】
;=========================================
[eval exp="f.hud_time = '8:50'; f.hud_place = '出社'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_walk.mp3" restart="false"]

;[bg storage="（オフィス（朝））" time="500"]
;[場面：駅のホーム（朝）]
[bg storage="bg_station.gif" time="500"]

#
第3章 3日目。昨日の障害から、一夜が明けた。[p]
会社に行きたくない、と思った。それでも、足は、会社に向かった。[p]

;[場面：自動ドアの前]
[bg storage="bg_entrance_door.gif" time="500"]

#おまえ
（自動ドアが、開く）[p]
（……今日は、挟まれたい気分だ）[p]
#同期
おう……おはよう[p]
#おまえ
おはよう……[p]
#同期
今日は、挟まれなかったな[p]
#おまえ
……そうだね[p]
;（心配そうな顔）
#同期
…………[p]
;※いつもなら、ツッコミを入れる場面。今日は、ツッコミが出てこない

;[場面：オフィスの中。空気が、重い]
[bg storage="bg_office_summer.gif" time="500"]

#
オフィスは、静かだった。[p]
誰も、大声を出さない。[p]

;[場面：先輩が、席にいる]

#先輩
……おはよう[p]
#おまえ
おはようございます[p]
#先輩
…………[p]
#おまえ
（先輩の、声が、小さい）[p]
（いつもの『全力で、走るぞ！』が、ない）[p]

;[場面：リーダーが、近づく]

#リーダー
おはよう。……今日は、復旧のあとの、確認作業がある[p]
#おまえ
（あれ、リーダーの、話し方が……）[p]
#リーダー
昨日のことは、ちゃんと振り返る。報告書も、書く必要がある[p]
#おまえ
はい……[p]
（いつもの『おやおや』も、『おk』も、ない）[p]

;[場面：社長が、入ってくる]

#社長
…………[p]
#おまえ
（何を言われるのか、わからなくて、こわい）[p]
#社長
新人[p]
#おまえ
……はい[p]
#社長
…………報告書は、今日中に出せ。……以上だ[p]
#おまえ
……はい[p]
#
社長は、静かに去っていった。いつもの奇行は、なかった。[p]
#同期
……何も、なかったな[p]
#おまえ
……何かされたほうが、まだ、ましだった[p]
;※奇行も「いいか、よく聞け」もない社長が、一番、怖い

;[選択肢：1回目（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：リーダーの信頼度＋1
;選択肢3：信頼度の増減なし
;※場面の判断なので3択。どれを選んでも、次の場面につながる
#
昨日のことで、まず、誰に謝る？
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="24"  x="290"  width="700"  y="120"  text="先輩に、謝る"  target="*c1_1"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="24"  x="290"  width="700"  y="195"  text="リーダーに、謝る"  target="*c1_2"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="24"  x="290"  width="700"  y="270"  text="誰にも、謝れず、席に座る"  target="*c1_3"  ]
[s]

*c1_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#おまえ
先輩、昨日は、本当に、すみませんでした[p]
#先輩
…………[p]
……謝る前に、何がまずかったか、考えろ[p]
#おまえ
はい……[p]
#先輩
それが、今日のお前の仕事だ[p]

@jump target="*c1_end"

*c1_2
[cm]
[eval exp="f.t_leader += 1"]
;◆2を選んだ場合
#おまえ
リーダー、昨日は、ご迷惑を、おかけしました[p]
#リーダー
……謝罪は、受け取る。でも、大事なのは、次にどう活かすか、だよ[p]
#おまえ
はい[p]

@jump target="*c1_end"

*c1_3
[cm]
;◆3を選んだ場合
#おまえ
（……言葉が、出てこない）[p]
（席に、座るしか、なかった）[p]
@jump target="*c1_end"

*c1_end

;――朝会：引き継ぎと、今日のチケット――
[eval exp="f.hud_time = '9:00'; f.hud_place = '朝会'"]
[call storage="system/hud.ks"]
#リーダー
……朝会。引き継ぎは「サービスは、夜のうちに復旧」[p]
今日のお仕事は2件。昨日のことは、午後にみんなで振り返ろう[p]
[eval exp="f.tk_total = 2"]
;=========================================
; 【業務前半】（問題5問）アクセス権限
;=========================================
[eval exp="f.correct_am = 0"]
[eval exp="f.hud_time = '9:30'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：会議室]
[bg storage="bg_meeting_room.gif" time="500"]

#リーダー
今日は、昨日の障害の振り返りをする[p]
そのために、まず、アクセス権限の話をしよう[p]
#おまえ
アクセス権限、ですか[p]
#リーダー
昨日、君は、ログを全部消せる権限を、持っていた[p]
それが、危険だったんだ[p]
[eval exp="f.tk_no = '#0714'; f.tk_from = '情報システム部'; f.tk_title = '退職した人のアカウントが、残っている'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：アクセス制御――
#リーダー
……今日は、俺から。だれが、どのデータを、どこまで見ていいか。それを決めるのが「アクセス制御」だよ[p]
人とデータの、組合せごとに決めるんだ。……昨日みたいに、何でもできる状態は、こわいからね[p]
[eval exp="f.terms['アクセス制御'] = 'だれが、どのデータに、どこまでさわってよいかを決めること。データと利用者の組合せごとに決める'; f.toast = '用語図鑑に「アクセス制御」を記録した'"]
[call storage="system/toast.ks"]

;Q1 アクセス制御／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q1】[r]
データベースの内容を、利用者の業務の機密性に応じて限定的に表示するようにしたい。その手法として、最も適切なものはどれか。
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="アクセス権を、データと利用者の組合せに対して設定する。"  target="*Q1_ok"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="利用者ごとに限定されたデータベースの複製を配布する。"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="利用者ごとに専用のデータ項目（列）を設ける。"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="324"  text="レコードごとにパスワードを設定して保護する。"  target="*Q1_ng"  ]
[s]

*Q1_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#リーダー
そう。誰に、何をさせるか、決めておくんだ[p]
#
【解説】誰が、どのデータに、どこまで触れてよいかを決めるのが、アクセス権の設定（アクセス制御）。データと利用者の組合せごとに決める。[p]
@jump target="*Q1_end"

*Q1_ng
[cm]
[eval exp="f.wrong_today.push('アクセス制御')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
利用の範囲を決めるのが、アクセス制御だよ[p]
#
【解説】誰が、どのデータに、どこまで触れてよいかを決めるのが、アクセス権の設定（アクセス制御）。データと利用者の組合せごとに決める。[p]
@jump target="*Q1_end"

*Q1_end

;――学ぶ：最小権限の原則――
#先輩
……権限は、必要な分だけ。キーパー以外は、手を使えないのと同じだ[p]
そうすれば、見ちゃいけないものを見たり、書きかえちゃいけないものを書きかえたりを、防げる[p]
[eval exp="f.terms['最小権限の原則'] = '仕事に必要な、いちばん小さな権限だけを渡す考え方。情報漏えいや改ざんを防ぐ'; f.toast = '用語図鑑に「最小権限の原則」を記録した'"]
[call storage="system/toast.ks"]

;Q2 最小権限の原則／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;※昨日の失敗の根本原因の一つ（新人が、重要なファイルを全て消せる権限を持っていた）
;問題文が長いので、メッセージ欄を上に広げる（選択肢の下まで。答えたら元に戻す）
[position layer="message0" page="fore" top="388" height="320"]
[font size="22"]
#
【Q2】[r]
セキュリティ対策の目的①〜④のうち、適切なアクセス権を設定することによって効果があるものだけを全て挙げたものはどれか。[r]
①　DoS攻撃から守る。　　②　情報漏えいを防ぐ。　　③　ショルダハッキングを防ぐ。　　④　不正利用者による改ざんを防ぐ。
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="①、②"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="①、③"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="②、④"  target="*Q2_ok"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="324"  text="③、④"  target="*Q2_ng"  ]
[s]

*Q2_ok
[cm]
[resetfont]
[position layer="message0" page="fore" top="488" height="220"]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#リーダー
権限の設定で、漏えいと改ざんは防げる。昨日の、俺たちの反省点でもある[p]
#
【解説】アクセス権を適切に設定すると、見てはいけない人に見られること（漏えい）や、触ってはいけない人に書き換えられること（改ざん）を防げる。仕事に必要な最小限の権限だけを渡す考え方を、最小権限の原則という。[p]
@jump target="*Q2_end"

*Q2_ng
[cm]
[eval exp="f.wrong_today.push('最小権限の原則')"]
[resetfont]
[position layer="message0" page="fore" top="488" height="220"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
アクセス権で防げるのは、漏えいと改ざん。必要なものだけ渡す。それが最小権限の原則だよ[p]
#
【解説】アクセス権を適切に設定すると、見てはいけない人に見られること（漏えい）や、触ってはいけない人に書き換えられること（改ざん）を防げる。仕事に必要な最小限の権限だけを渡す考え方を、最小権限の原則という。[p]
@jump target="*Q2_end"

*Q2_end

;[場面転換：主人公が、うつむいている]

#リーダー
……聞いてる？[p]
#おまえ
あ、すみません。聞いています[p]
#リーダー
顔色が、悪いね[p]
#おまえ
大丈夫です[p]
#リーダー
……無理は、しないでね[p]
;※リーダーの口調が、少しだけ、いつもの「〜だね」に戻りかける

;――学ぶ：パスワード管理――
#リーダー
パスワードも、もう一回。仕事のパスワードを、私用のサイトで使い回さない。初めにもらったパスワードは、すぐ変える[p]
[eval exp="f.terms['パスワード管理'] = '仕事のパスワードを私用で使い回さない。初期パスワードはすぐ変える'; f.toast = '用語図鑑に「パスワード管理」を記録した'"]
[call storage="system/toast.ks"]

;Q3 パスワード管理／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q3】[r]
パスワード管理に関する記述のうち、適切なものはどれか。
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="業務システムで使用しているパスワードを、私的なインターネットサービスの利用では使用しない。"  target="*Q3_ok"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="初期パスワードは、システムのログイン操作に慣れるまで変更しない。"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="数個のパスワードを用意しておき、それを使い回す。"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="324"  text="パスワードは、平文のファイルに格納してPCへ保存しておく。"  target="*Q3_ng"  ]
[s]

*Q3_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#リーダー
パスワードは、使い回さない。基本だね[p]
#
【解説】仕事用のパスワードを、私用のサービスで使い回さない。初期パスワードはすぐ変える。使い回しや、そのままの文字でファイルに保存するのは、危ない。[p]
@jump target="*Q3_end"

*Q3_ng
[cm]
[eval exp="f.wrong_today.push('パスワード管理')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
パスワードの使い回しや、そのままの保存は、危険だよ[p]
#
【解説】仕事用のパスワードを、私用のサービスで使い回さない。初期パスワードはすぐ変える。使い回しや、そのままの文字でファイルに保存するのは、危ない。[p]
@jump target="*Q3_end"

*Q3_end
#リーダー
退職した人のアカウントは、止めたね。ついでに、顧客データベースの権限も、見直そう[p]
だれに、どこまで見せるか。仕事に必要な分だけ、だよ[p]
;タスク：人ごとに、顧客データベースの権限を決める（最小権限。12/14 に、シュレッダーから入れかえ）
[eval exp="f.task_type = 'perm'; f.task_who = 'leader'"]
[call storage="system/task.ks"]
[call storage="system/ticket.ks" target="*close"]
;[場面：業務前半の終わり]

#リーダー
前半は、ここまで。お昼にしよう[p]
#おまえ
……はい[p]
#リーダー
食事は、ちゃんととってね。……魚肉ソーセージ、一本あげるよ[p]
#おまえ
……ありがとうございます[p]

;=========================================
; 【昼休み】（先輩の評価）
;=========================================
[eval exp="f.hud_time = '12:00'; f.hud_place = '昼休み'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_easygoing.mp3" restart="false"]

;[場面：屋上]
[bg storage="bg_rooftop.gif" time="500"]

#
いつもなら、先輩が、元気に、成績を聞いてくる時間だ。[p]

;▼分岐（午前の正解数 f.correct_am で切り替え）
[if exp="f.correct_am >= 3"]
;◆3問とも正解のとき
;（小声）
#先輩
……よくできてるな[p]
#おまえ
ありがとうございます[p]
#先輩
…………[p]

[elsif exp="f.correct_am >= 2"]
;◆2問正解のとき
#先輩
……そうか[p]
#おまえ
はい[p]

[else]
;◆1問以下のとき
#先輩
……調子が、悪いのか[p]
#おまえ
すみません[p]
#先輩
謝らなくていい。体調は、大事にしろ[p]
[endif]

;[場面：営業が、近づいてくる]

#営業
……そこの[p]
#おまえ
はい[p]
#営業
……昨日のこと、聞いた[p]
#おまえ
……すみません[p]
#営業
……こっちに謝っても、仕方ない。客に謝るのは、こっちの役目[p]
……一つだけ[p]
#おまえ
はい[p]
#営業
……AIの、せいにだけは、するな[p]
#おまえ
えっ[p]
#営業
……確認を怠ったのは、お前。AIは、道具。実行したのは、人間[p]
#おまえ
……はい[p]
#営業
……責任を認めたやつは、次に進める[p]
……認めないやつは、同じ失敗を、繰り返す[p]
#おまえ
（言葉は少ないけど、真剣だ）[p]
;※営業は、傷口に塩を塗るのではなく、立ち直るための条件を、示す

;=========================================
; 【業務後半】（問題5問）障害対応の考え方・事後の振り返り
;=========================================
[eval exp="f.hud_time = '13:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：午後・会議室]
[bg storage="bg_meeting_room.gif" time="500"]

#リーダー
午後は、障害報告書を作ろう[p]
何が起きて、なぜ起きて、次にどうするか。それを、整理するんだ[p]
#おまえ
はい[p]

;[場面：パソコンの画面。AIが、勝手に、顔を出す]

#AI
こんにちは！ 障害報告書を、お手伝いします！ お任せください！[p]
#おまえ
……いらない[p]
#AI
大丈夫です！ 今回の障害の原因は、ログが多すぎたことです！ あなたに、責任は、ありません！ 100%、あなたの、せいではありません！[p]
#おまえ
…………[p]
（慰めてくれてる？ いや、違う）[p]
（それは、確認しないで実行した、俺の責任だ）[p]
[eval exp="f.tk_no = '#0715'; f.tk_from = '社長'; f.tk_title = '障害報告書の作成と、振り返り'"]
[call storage="system/ticket.ks" target="*in"]
#リーダー
報告書を書く前に、昨日のログから、何が起きたかを、拾い出そう[p]
;▼お仕事の結果で変わる：きのうの午前（scene3_2）に、ログの確認をミスなしでできたか
[if exp="(f.tc || {}).log_morning === true"]
……きのうの午前、君がログを確かめてくれたとき、エラーは、まだ出てなかったね。あれが、ちゃんとした手がかりになる。そこから先を、見ていこう[p]
[elsif exp="(f.tc || {}).log_morning === false"]
きのうの午前のログ確認は、少し、あわててたね。……大丈夫。今日は、一行ずつ、一緒に見ていこう[p]
[endif]
;タスク：昨日のログから、ERROR の行を探す
[eval exp="f.task_type = 'log'; f.task_who = 'leader'"]
[call storage="system/task.ks"]
;――学ぶ：grep――
#リーダー
見つかったね。今みたいに、何万行もあるログの中から、「ERROR」の行だけを、拾い出すのが「grep」だよ[p]
#先輩
探したい言葉だけを、ザルで、すくい上げる感じだぜ！[p]
[eval exp="f.terms['grep'] = 'ファイルの中から、指定した文字を含む行だけを探して表示するLinuxのコマンド。ログからエラーを探すときに使う'; f.toast = '用語図鑑に「grep」を記録した'"]
[call storage="system/toast.ks"]

;Q4 grep／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q4】[r]
ログファイルの中から、「ERROR」という文字を含む行だけを、探し出すコマンドは？
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="cd"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="mkdir"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="grep"  target="*Q4_ok"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="324"  text="pwd"  target="*Q4_ng"  ]
[s]

*Q4_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#おまえ
（探したい言葉で、すくい上げる。grep）[p]
#
【解説】grep は、ファイルの中から、指定した文字を含む行だけを、探して表示する。ログからエラーを探すときに、よく使う。[p]
@jump target="*Q4_end"

*Q4_ng
[cm]
[eval exp="f.wrong_today.push('grep')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#おまえ
（何万行も、目で探すのは、無理だ。grep で、すくい上げるんだった）[p]
#
【解説】grep は、ファイルの中から、指定した文字を含む行だけを、探して表示する。ログからエラーを探すときに、よく使う。[p]
@jump target="*Q4_end"

*Q4_end

;[場面：拾い出した、ERROR の行を、読む]
#おまえ
……あれ？ 同じエラーが、夜中から、何十万回も、出てる[p]
#リーダー
夜中に動く、集計のプログラムが、うまく終われなくて、同じエラーを、ずっと書き続けていたんだね[p]
それで、ログがどんどんふくらんで、ディスクが、いっぱいになったんだよ[p]
#おまえ
（原因は、「ログが多すぎた」じゃない。止まらないプログラムが、あったんだ）[p]

;――学ぶ：kill――
#先輩
そういう、暴れてるプログラムは、ps で番号を見つけて、「kill」で止めるんだ！[p]
選手交代で、ピッチから下げる感じだぜ！[p]
#リーダー
ただし、止めていいプログラムかどうかは、先に、確かめてからね[p]
[eval exp="f.terms['kill'] = '動いているプロセス（プログラム）を、番号を指定して止めるLinuxのコマンド。止めてよいかを確かめてから使う'; f.toast = '用語図鑑に「kill」を記録した'"]
[call storage="system/toast.ks"]

;Q5 kill／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q5】[r]
止まらなくなったプロセスを、番号を指定して止めるコマンドは？
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="ls"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="kill"  target="*Q5_ok"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="tail"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="324"  text="df"  target="*Q5_ng"  ]
[s]

*Q5_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#おまえ
（ps で見つけて、kill で止める）[p]
#
【解説】kill は、動いているプロセスを、番号（プロセスID）を指定して止める。止めてよいプロセスか、先に確かめてから使う。[p]
@jump target="*Q5_end"

*Q5_ng
[cm]
[eval exp="f.wrong_today.push('kill')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
ピッチから下げるのは、kill だぜ！[p]
#
【解説】kill は、動いているプロセスを、番号（プロセスID）を指定して止める。止めてよいプロセスか、先に確かめてから使う。[p]
@jump target="*Q5_end"

*Q5_end

[eval exp="f.terms['AIの答えの確認'] = 'AIは、自信満々にまちがえることがある。使う前に、人が正しいか確かめる'; f.toast = '用語図鑑に「AIの答えの確認」を記録した'"]
[call storage="system/toast.ks"]

;Q6 AI提案の見極め（報告書）／2択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;選択肢2（f.ai_ok＋1）
;※この見極めは、避けられる。2日目の失敗と違って、ここは、自分で選べる
;※不正解でも、営業と、リーダーが、止める
#
【Q6】[r]
AIが作った、障害報告書の案を、どう扱う？
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="責任がないと書いてあるので、そのまま、提出する"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="事実と、合っているか確認して、自分の責任も、含めて書き直す"  target="*Q6_ok"  ]
[s]

*Q6_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.ai_ok += 1"]
#
【正解！】[l][r]
#おまえ
……僕の、責任だ。ちゃんと、書こう[p]
@jump target="*Q6_end"

*Q6_ng
[cm]
[eval exp="f.wrong_today.push('AIの答えの確認')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#営業
……そのまま、出す気か。……それが、一番ダメなやつ[p]
@jump target="*Q6_end"

*Q6_end

;――学ぶ：再発防止――
#リーダー
同じことを、二度と起こさないためには、どうしたらいいかな[p]
[eval exp="f.terms['再発防止'] = '同じ障害を二度と起こさないための対策。まず、作業前に確認する手順を決める'; f.toast = '用語図鑑に「再発防止」を記録した'"]
[call storage="system/toast.ks"]

;Q7 再発防止／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q7】[r]
今回のような障害を、二度と起こさないために、まず、取り組むべきことは？
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="反省文を、100枚書く"  target="*Q7_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="作業の前に、確認する手順を、決める"  target="*Q7_ok"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="新人を、二度と、当番にしない"  target="*Q7_ng"  ]
[s]

*Q7_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#リーダー
そう。仕組みを、作るんだよ[p]
@jump target="*Q7_end"

*Q7_ng
[cm]
[eval exp="f.wrong_today.push('再発防止')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
人を責めるより、手順を見直すほうが、再発を防げるよ[p]
@jump target="*Q7_end"

*Q7_end

;――学ぶ：ポストモーテム――
#先輩
……振り返りってのは、犯人さがしじゃねえ。次の試合に、勝つためのもんだ[p]
[eval exp="f.terms['ポストモーテム'] = '障害のあとの振り返り。だれかを責めるためではなく、原因を理解して次を防ぐための場'; f.toast = '用語図鑑に「ポストモーテム」を記録した'"]
[call storage="system/toast.ks"]

;Q8 振り返り（ポストモーテム）／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q8】[r]
障害の、振り返りの、目的として、最も適切なものは？
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="責任者を、見つけて、罰する"  target="*Q8_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="原因を理解して、再発を防ぐ"  target="*Q8_ok"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="反省した、と見せる"  target="*Q8_ng"  ]
[s]

*Q8_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#リーダー
その考え方が、一番大事だよ[p]
#
【解説】振り返りは、責める場ではなく、次の障害を、防ぐための場。[p]
@jump target="*Q8_end"

*Q8_ng
[cm]
[eval exp="f.wrong_today.push('ポストモーテム')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
目的は、次に同じことを、起こさないことだよ[p]
#
【解説】振り返りは、責める場ではなく、次の障害を、防ぐための場。[p]
@jump target="*Q8_end"

*Q8_end
[call storage="system/ticket.ks" target="*close"]
;[場面：業務後半の終わり]

#リーダー
……報告書、提出に行こうか[p]
#おまえ
はい[p]

;[場面：社長室。報告書を、提出する]
[bg storage="bg_president_room.gif" time="500"]
[fadeoutbgm time="1500"]

#社長
……読んだぜ[p]
#おまえ
はい[p]
#社長
…………[p]
AIのせいに、していないな[p]
#おまえ
はい。確認しなかったのは、自分の責任です[p]
#社長
……そうか[p]
それだけは、評価するぜ[p]
#おまえ
……えっ[p]
#社長
ただし、許したわけじゃない。……いいか、よく聞け……以上だ[p]
#おまえ
（……結局、続きはなかった。でも、少しだけ、楽になった）[p]
;※社長が、ほんの少しだけ、認める。ただし、完全には、許していない

;=========================================
; 【日報】今日やったことをまとめて、提出する
;=========================================
[eval exp="f.hud_time = '17:30'; f.hud_place = '日報'"]
[call storage="system/hud.ks"]
[call storage="system/nippo.ks"]
[if exp="f.day_rate >= 0.8"]
#先輩
……報告書も、振り返りも、逃げずにやったな。それで、いい[p]
[elsif exp="f.day_rate >= 0.5"]
#リーダー
今日は、つらい日だったね。でも、ちゃんと向き合えたよ[p]
[else]
#リーダー
今日は、何も考えられなかったよね。それでいいよ。今夜は、ゆっくり休んで[p]
[endif]

;=========================================
; 【終業後】（誰と過ごすか）
;=========================================
[eval exp="f.hud_time = '18:00'; f.hud_place = '退社'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：夕方・オフィス。人が、少ない]
[bg storage="bg_office_evening.gif" time="500"]

#
3日目の仕事が、終わった。[p]
昨日より、少しだけ、空気が、軽くなった気がする。[p]

;[選択肢：終業後（信頼度）]
;選択肢1：同期の信頼度＋1
;選択肢2：営業の信頼度＋1
;選択肢3：信頼度の増減なし
;※3択。どれを選んでも、次の場面につながる
#
今日の夕方、どうする？
;選択肢のボタンの間かくがそろっていなかったので、横に広げて1行にし、縦の間かくを75にそろえた
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="24"  x="60"  width="1040"  y="120"  text="同期に、「一緒に帰ろう」と、声をかける"  target="*c2_1"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="24"  x="60"  width="1040"  y="195"  text="営業に、「さっきのことを、ありがとうございました」と伝える"  target="*c2_2"  ]
[glink  color="black"  storage="ch1_3/scene3_3.ks"  size="24"  x="60"  width="1040"  y="270"  text="誰にも話さず、まっすぐ、帰る"  target="*c2_3"  ]
[s]

*c2_1
[cm]
[eval exp="f.t_douki += 1"]
;◆1を選んだ場合
#同期
おう、もちろんだ。一緒に帰ろうぜ[p]
昨日のこと、オデ、何もできなかった。わりィ[p]
#おまえ
同期が、謝ることじゃない[p]
#同期
いや……。明日、少しだけ、話させてくれよな[p]
#おまえ
……わかった[p]
;※4日目の、伏線（同期が、主人公を頼りに、くる）

@jump target="*c2_end"

*c2_2
[cm]
[eval exp="f.t_eigyo += 1"]
;◆2を選んだ場合
#営業
……礼は、いらない。……仕事ができるようになってから、言え[p]
……ただ、今日の報告書は、よかった[p]
#おまえ
ありがとうございます[p]
#営業
……明日から、また[p]

@jump target="*c2_end"

*c2_3
[cm]
;◆3を選んだ場合
;[場面：夕方の、会社の前]
[bg storage="bg_company_front_evening.gif" time="500"]
#
一人で、駅に向かう。足が、重い。[p]
#おまえ
（明日、また、会社に来られるのかな）[p]
@jump target="*c2_end"

*c2_end

;=========================================
; 【自宅】（リザルト）
;=========================================
[call storage="system/home.ks"]

;次のファイルへ
@jump storage="ch1_3/scene3_4.ks"
