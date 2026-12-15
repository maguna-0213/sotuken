;=========================================
; 第1章 1日目（4月1日）
; 「仕事の1日」の形
;   朝 → 出社 → 朝会 → 業務前半（チケット2件：会話で学ぶ → 3問）→ 昼休み
;   → 業務後半（チケット1件・割り込み・定例：会話で学ぶ → 3問）→ 日報 → 終業後 → 自宅（クリックで行動）
;   右上に「今の状況」（system/hud.ks）、チケットは system/ticket.ks、日報は system/nippo.ks
;   問題は「その直前の会話で、キャラが説明したこと」を使えば解ける。
;   まちがえたら、別のキャラが、ちがうたとえで説明し直す。
;=========================================

*start
;ゲーム開始：変数の初期化（信頼度・点数・フラグ・お金・用語図鑑）
[eval exp="f.t_senpai = 0; f.t_leader = 0; f.t_eigyo = 0; f.t_douki = 0; f.shacho = 0"]
[eval exp="f.term_q = 0; f.term_ok = 0; f.correct_am = 0; f.ai_ok = 0; f.confess = 0; f.arrogant = 0"]
[eval exp="f.money = 70000; f.slot_count = 0; f.slot_total = 0; f.study = 0; f.terms = {}; f.wrong_today = []"]
[eval exp="f.task_count = 0; f.task_fast = 0; f.task_clean = 0; f.task_clean_type = {}; f.task_type_n = {}; f.tc = {}"]
[eval exp="f.met_senpai = false; f.met_leader = false; f.met_eigyo = false; f.met_douki = false"]

[cm]
[clearfix]
[start_keyconfig]

;このゲームで登場するキャラクターを宣言（立ち絵を用意したら、ここに足す）
;haruki
[chara_new  name="haruki" storage="chara/haruki/kimoharuki.jpg" jname="はるき"  ]

;章の始まりの演出
[eval exp="f.tr_chapter = '第1章'; f.tr_title = '自動ドアは、新人を選ぶ'; f.tr_date = '4月1日'"]
[call storage="system/transition.ks" target="*chapter"]


;=========================================
; 【朝】
;=========================================
;[場面：主人公の部屋（朝）。目が覚める]
[bg storage="bg_home_morning.gif" time="500"]
[playbgm storage="bgm_walk.mp3" restart="false"]
#
4月1日。今日から、社会人1年目だ。[p]
#おまえ
（緊張で、昨日はあまり眠れなかった。……でも、がんばるぞ）[p]

;[場面：会社の入口。スーツの男が、自動ドアに挟まっている]
;1枚絵（イベントCG）のあいだは、立ち絵を出さない（絵の中の同期と、立ち絵が重なって、同期が2人いるように見えるため）
;ここで話すキャラは、画面の外から、声だけで話す
[chara_hide_all time="200"]
[bg storage="ev_door_stuck.gif" time="500"]
[eval exp="f.hud_time = '8:50'; f.hud_place = '出社'"]
[call storage="system/hud.ks"]
#？？？
おっ、お前も新入社員か？ よかったァ、一人じゃ心細くてよ[p]
#おまえ
はい。……あの、ドアに挟まってますけど[p]
#？？？
大丈夫、オデに任せろ！[p]
#おまえ
（今、オデって言った？ ……任せられる状況じゃない）[p]

;――選択肢（信頼度）――
;選択肢1：同期の信頼度＋1
;選択肢2：リーダーの信頼度＋1（ちょうど通りかかる）
#
どうする？
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="290"  width="700"  y="150"  text="ドアから、引っぱり出してあげる"  target="*c1_douki"  ]
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="290"  width="700"  y="230"  text="通りかかった人に、助けを呼ぶ"  target="*c1_leader"  ]
[s]

*c1_douki
[cm]
[playse storage="se_autodoor_open.mp3"]
;ドアが開いた。挟まっていない入口の絵に切りかえる（ここからは、立ち絵を出してよい）
[bg storage="bg_entrance_door.gif" time="300"]
;▽立ち絵：同期（ここで、はじめて顔が見える）
#？？？
ぶはァッ！ 助かったぜ！ お前、いいやつだな！ オデは、お前の同期だ！[p]
[eval exp="f.met_douki = true; f.t_douki += 1; f.toast = '同期の信頼度が上がった！'"]
[call storage="system/toast.ks"]
;▽立ち絵：リーダー
#リーダー
おやおや、朝から元気だね。俺は、運用チームのリーダー。よろしくね[p]
[eval exp="f.met_leader = true"]
@jump target="*c1_end"

*c1_leader
[cm]
#おまえ
すみません！ 人が、ドアに挟まってます！[p]
;リーダーは、まだ1枚絵のあいだなので、画面の外から声だけで話す
#リーダー
おやおや……新人さんだね。はい、センサーに手をかざして、と[p]
[playse storage="se_autodoor_open.mp3"]
;ドアが開いた。挟まっていない入口の絵に切りかえる（ここからは、立ち絵を出してよい）
[bg storage="bg_entrance_door.gif" time="300"]
;▽立ち絵：リーダー
#リーダー
俺は、運用チームのリーダー。困ったら、まず人を呼ぶ。いい判断だね。おkだよ[p]
[eval exp="f.met_leader = true; f.t_leader += 1; f.toast = 'リーダーの信頼度が上がった！'"]
[call storage="system/toast.ks"]
;▽立ち絵：同期（ここで、はじめて顔が見える）
#？？？
助かったぜ……。オデは、お前の同期だ！ よろしくな！[p]
[eval exp="f.met_douki = true"]

*c1_end
#リーダー
はい、これが君たちの社員証。ゲートのリーダーに、スッとかざしてね[p]
;タスク：社員証をかざして、オフィスに入る
[eval exp="f.task_type = 'card'; f.task_who = 'leader'"]
[call storage="system/task.ks"]
;お仕事の結果をメモ（3日目の朝、同期のセリフが変わる：scene1_3）
[eval exp="f.tc = f.tc || {}; f.tc.gate = f.task_last.clean"]

;[場面：オフィス。社長が現れる]
;入口で出していた立ち絵は、いったん消してから、オフィスへ
[chara_hide_all time="200"]
[bg storage="bg_office.gif" time="500"]
[eval exp="f.hud_time = '9:00'; f.hud_place = '朝会'"]
[call storage="system/hud.ks"]
#？？？
……ふっ。そこの二人、新入社員か。遅いぜ……[p]
#おまえ
まだ、始業の30分前ですが[p]
#社長
俺の30分前は、もう遅いんだぜ……。いいか、よく聞け……[p]
#
社長は、それ以上なにも言わずに、その場でくるりと一回転して去っていった。[p]
#おまえ
（……今の、何だったんだ）[p]
#リーダー
sry、社長はいつもあんな感じなんだ。すぐ慣れるよ。……たぶんね[p]

#リーダー
さて、君たちの指導役を紹介するね[p]
#先輩
おう！ 新人か！ 今日から俺が指導役だぜ！ 一緒に、ゴールまで走り抜けるぞ！[p]
[eval exp="f.met_senpai = true"]
#おまえ
（……熱い人だ）[p]

;――朝会：今日の予定と「チケット」――
#リーダー
じゃあ、朝会ね。毎朝9時に、今日やることを、みんなで確認するんだ[p]
うちのチームには、社内のあちこちから「これ、やって」っていう依頼が届く[p]
依頼は「お仕事」として1件ずつ登録して、片付けたら「完了」にするよ。ITの現場では、これを「チケット」って呼ぶんだ。今日は、3件やってもらうよ[p]
[eval exp="f.tk_total = 3"]
[eval exp="f.terms['チケット'] = '仕事の依頼を1件ずつ登録したもの（このゲームの「お仕事」）。片付けたら「クローズ（完了）」にする'; f.toast = '用語図鑑に「チケット」を記録した'"]
[call storage="system/toast.ks"]
#先輩
新人の最初の試合だ！ 右上の「お仕事」を、全部片付けるぞ！[p]


;=========================================
; 【業務前半】チケット #0401・#0402 → Q1〜Q3
;=========================================
[bg storage="bg_team_desk.gif" time="500"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]
[eval exp="f.correct_am = 0"]
[eval exp="f.hud_time = '9:30'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]

;チケット #0401：取引先への案内メール（報連相・BCC）
[eval exp="f.tk_no = '#0401'; f.tk_from = '営業部'; f.tk_title = '取引先10社へ、案内メールを送る'"]
[call storage="system/ticket.ks" target="*in"]
#先輩
最初のお仕事だ！ 営業部から「取引先10社に、新サービスの案内メールを送って」だってよ[p]
#おまえ
いきなり、お客さま宛てですか[p]

;――学ぶ：報連相（先輩・サッカーのたとえ）――
#先輩
その前に、1つだけ教えておくぜ。いいか、新人。仕事は、サッカーと同じだ[p]
試合中にボールを取られたら、どうする？ 黙ってるか？[p]
#おまえ
……すぐ、味方に声をかけます[p]
#先輩
そうだ！ 黙ってたら、そのまま失点するだろ？ 仕事のミスも、同じだぜ[p]
ミスに気づいたら、すぐ声を出す。これが「報連相」の「報告」だ！[p]
#リーダー
報告・連絡・相談、で報連相。悪い知らせほど、早く伝えるのがコツだよ[p]
[eval exp="f.terms['報連相'] = '報告・連絡・相談。悪い知らせほど、早く伝える'; f.toast = '用語図鑑に「報連相」を記録した'"]
[call storage="system/toast.ks"]

;Q1 報連相（会話：ボールを取られたら、すぐ声を出す）
[eval exp="f.term_q += 1"]
[playse storage="se_quiz_question.mp3"]
#
【Q1】作業中に、自分のミスに気づいた。どうする？
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="190"  width="900"  y="110"  text="すぐに、先輩に報告する"  target="*Q1_ok"  ]
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="190"  width="900"  y="190"  text="自分で直してから、あとで報告する"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="190"  width="900"  y="270"  text="バレなければ、黙っておく"  target="*Q1_ng"  ]
[s]
*Q1_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#先輩
ゴールだぜ！ 声を出せるやつは、チームを救うんだ！[p]
@jump target="*Q1_end"
*Q1_ng
[cm]
[playse storage="se_wrong.mp3"]
[eval exp="f.wrong_today.push('報連相')"]
#リーダー
おしいね。……魚肉ソーセージが傷んでるのに気づいたら、すぐ言ってほしいよね？[p]
言うのが遅いほど、食べちゃう人が増える。ミスも、同じだよ。すぐ報告、だね[p]
*Q1_end

;――学ぶ：BCC（先輩・観客席のたとえ）――
#先輩
次は、メールだ！ 宛先には「TO」「CC」「BCC」の3つがある[p]
TOは、パスを出す相手。CCは、ベンチから見ている仲間だ[p]
#同期
じゃあ、BCCは？[p]
#先輩
BCCは、観客席から、こっそり見ている人だ。ほかの人からは、誰がいるか見えないぜ[p]
#おまえ
（BCCに入れた人のアドレスは、ほかの人に見えない……と）[p]
[eval exp="f.terms['BCC'] = 'メールの宛先の1つ。BCCに入れた人のアドレスは、ほかの受け取り手に見えない'; f.toast = '用語図鑑に「BCC」を記録した'"]
[call storage="system/toast.ks"]

;Q2 BCC（会話：観客席から、こっそり見ている人）
[eval exp="f.term_q += 1"]
[playse storage="se_quiz_question.mp3"]
#
【Q2】お客さま10人に、まとめて案内メールを送る。お互いのアドレスは、見せたくない。どこに入れる？
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="190"  width="900"  y="110"  text="TO"   target="*Q2_ng"  ]
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="190"  width="900"  y="190"  text="CC"   target="*Q2_ng"  ]
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="190"  width="900"  y="270"  text="BCC"  target="*Q2_ok"  ]
[s]
*Q2_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#先輩
ナイスシュート！ お客さまのアドレスを守るのも、立派な守備だぜ！[p]
@jump target="*Q2_end"
*Q2_ng
[cm]
[playse storage="se_wrong.mp3"]
[eval exp="f.wrong_today.push('BCC')"]
#リーダー
それだと、全員のアドレスが、全員に丸見えになっちゃうね[p]
見せたくない宛先は、BCC。「こっそり見ている人」だったよね[p]
*Q2_end

#先輩
よし、実際に宛先を入れてみろ！ 取引先は、どこだったかな？[p]
;タスク：案内メールの宛先を、TO・CC・BCC に振り分ける
[eval exp="f.task_type = 'mail'; f.task_who = 'senpai'"]
[call storage="system/task.ks"]
#先輩
宛先はBCC、送る前に、もう一度確認……よし、送信！[p]
[call storage="system/ticket.ks" target="*close"]

;チケット #0402：新人アカウントのパスワード（パスワードの使い回し）
[eval exp="f.tk_no = '#0402'; f.tk_from = '総務部'; f.tk_title = '新人アカウントの、パスワード設定'"]
[call storage="system/ticket.ks" target="*in"]
#先輩
次のお仕事！ 総務部から「新人2人の、社内アカウントのパスワードを決めてください」だ！[p]

;――学ぶ：パスワード（同期の失敗 → 先輩・鍵のたとえ）――
#同期
なあ、オデ、パスワード覚えるの苦手でよ。全部「doukidoor」にしてるぜ！[p]
#おまえ
全部、同じなの！？[p]
#先輩
おいおい！ それは、家も車もロッカーも、同じ鍵にしてるのと同じだぜ[p]
1本盗まれたら、全部開いちまう。パスワードは、サービスごとに変えるんだ！[p]
[eval exp="f.terms['パスワードの使い回し'] = '同じパスワードを、いくつものサービスで使うこと。1つ漏れると、全部が危ない'; f.toast = '用語図鑑に「パスワードの使い回し」を記録した'"]
[call storage="system/toast.ks"]

;Q3 パスワード（会話：同じ鍵だと、1本盗まれたら全部開く）
[eval exp="f.term_q += 1"]
[playse storage="se_quiz_question.mp3"]
#
【Q3】パスワードの扱いとして、正しいものはどれ？
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="190"  width="900"  y="110"  text="覚えやすいように、全部同じにする"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="190"  width="900"  y="190"  text="サービスごとに、ちがうものにする"  target="*Q3_ok"  ]
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="190"  width="900"  y="270"  text="忘れないように、モニターに貼っておく"  target="*Q3_ng"  ]
[s]
*Q3_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#先輩
そうだ！ 鍵は、1本ずつ別にするんだぜ！[p]
#同期
……オデ、今夜、全部変えるぜ[p]
@jump target="*Q3_end"
*Q3_ng
[cm]
[playse storage="se_wrong.mp3"]
[eval exp="f.wrong_today.push('パスワードの使い回し')"]
#リーダー
それだと、1つ漏れただけで、ほかも全部、開いちゃうね[p]
パスワードは、サービスごとに変える。モニターに貼るのも、だめだよ[p]
*Q3_end
[call storage="system/ticket.ks" target="*close"]

#先輩
前半は、ここまで！ ハーフタイムだ。昼飯、行くぜ！[p]


;=========================================
; 【昼休み】
;=========================================
[bg storage="bg_break_space.gif" time="500"]
[playbgm storage="bgm_easygoing.mp3" restart="false"]
[eval exp="f.hud_time = '12:00'; f.hud_place = '昼休み'"]
[call storage="system/hud.ks"]
#先輩
前半の成績、見せてみろ！[p]
;午前の正解数で、先輩のひと言が変わる
[if exp="f.correct_am >= 3"]
#先輩
全問正解か！ 初日から、ハットトリックだぜ！[p]
[elsif exp="f.correct_am >= 2"]
#先輩
いい守備だったぜ！ 午後も、この調子だ！[p]
[else]
#先輩
ドンマイだ！ 試合は、まだ前半が終わっただけだぜ！[p]
[endif]

#同期
お、このコーヒーマシン、どうやって使うんだ？[p]
#
同期が、ボタンを連打した。[p]
#同期
ウオォォォッ！ ……お湯しか出ねェ[p]
#おまえ
それ、ボタンを押しすぎ。貸して。順番に押せば……[p]
;タスク：同期の代わりに、コーヒーを入れる
[eval exp="f.task_type = 'coffee'; f.task_who = 'douki'"]
[call storage="system/task.ks"]
#同期
うめェ！ お前、天才だな！[p]


;=========================================
; 【業務後半】チケット #0403・割り込み・定例 → Q4〜Q6
;=========================================
[bg storage="bg_team_desk.gif" time="500"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]
[eval exp="f.hud_time = '13:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]

;チケット #0403：資料が見つからない（クラウド）
[eval exp="f.tk_no = '#0403'; f.tk_from = '人事部'; f.tk_title = '研修資料が、どこにあるか分からない'"]
[call storage="system/ticket.ks" target="*in"]
#リーダー
午後のお仕事は、俺から。人事部が「研修資料が見つからない」って困ってるんだ[p]

;――学ぶ：クラウド（リーダー・魚肉ソーセージの倉庫のたとえ）――
#リーダー
この会社のデータは、ほとんど「クラウド」に置いてあるんだ[p]
#おまえ
クラウド……雲、ですか？[p]
#リーダー
そう。自分の冷蔵庫じゃなくて、大きな冷凍倉庫に、魚肉ソーセージを預ける感じだね[p]
インターネットがあれば、どこからでも取り出せる。会社のパソコンでも、家でもね[p]
[eval exp="f.terms['クラウド'] = 'インターネットの向こうのサーバに、データやソフトを置いて使う仕組み'; f.toast = '用語図鑑に「クラウド」を記録した'"]
[call storage="system/toast.ks"]

;Q4 クラウド（会話：倉庫に預けて、どこからでも取り出す）
[eval exp="f.term_q += 1"]
[playse storage="se_quiz_question.mp3"]
#
【Q4】インターネットの向こうのサーバに、データを置いて使う仕組みを何という？
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="190"  width="900"  y="110"  text="クラウド"      target="*Q4_ok"  ]
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="190"  width="900"  y="190"  text="USBメモリ"     target="*Q4_ng"  ]
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="190"  width="900"  y="270"  text="デスクトップ"  target="*Q4_ng"  ]
[s]
*Q4_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#リーダー
正解。倉庫の場所を、覚えたね。おkだよ[p]
@jump target="*Q4_end"
*Q4_ng
[cm]
[playse storage="se_wrong.mp3"]
[eval exp="f.wrong_today.push('クラウド')"]
#先輩
おしいぜ！ 雲の上のスタジアムに、ボールを預けておく感じだ[p]
どこからでも、蹴りに行ける。それが、クラウドだぜ！[p]
*Q4_end
#リーダー
じゃあ、ばらばらに置かれてる研修資料を、クラウドの正しいフォルダに入れてあげて[p]
;タスク：研修資料を、クラウドの正しいフォルダへ
[eval exp="f.task_type = 'cloud'; f.task_who = 'leader'"]
[call storage="system/task.ks"]
#リーダー
人事部には、クラウドの場所を教えておいたよ。これで、完了だね[p]
[call storage="system/ticket.ks" target="*close"]

;割り込み：同期に、あやしいメールが届く（チケットではない、急な相談）
[eval exp="f.hud_time = '14:30'; f.hud_place = '割り込み対応'"]
[call storage="system/hud.ks"]

;――学ぶ：あやしいメール（同期のメール → リーダー）――
#同期
なあ、知らない人から「至急！ 添付ファイルを開いてください」ってメールが来たぜ[p]
#リーダー
おやおや。開く前に、ちょっと待ってね[p]
知らない人からの「至急」は、まず疑う。開くと、ウイルスが入ることもあるんだ[p]
本物そっくりの、にせメールで、だまそうとする手口を「フィッシング」っていうよ[p]
#同期
……あぶねェ。もう少しで、クリックするところだったぜ[p]
[eval exp="f.terms['フィッシング'] = '本物そっくりの、にせのメールやサイトで、だまして情報やお金を盗む手口'; f.toast = '用語図鑑に「フィッシング」を記録した'"]
[call storage="system/toast.ks"]

;Q5 フィッシング（会話：知らない人の「至急」は、まず疑う）
[eval exp="f.term_q += 1"]
[playse storage="se_quiz_question.mp3"]
#
【Q5】知らない相手から「至急、添付ファイルを開いて」とメールが来た。どうする？
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="190"  width="900"  y="110"  text="至急なので、すぐ開く"            target="*Q5_ng"  ]
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="190"  width="900"  y="190"  text="開かずに、先輩やリーダーに相談する"  target="*Q5_ok"  ]
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="190"  width="900"  y="270"  text="返信して、相手に理由を聞く"        target="*Q5_ng"  ]
[s]
*Q5_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#リーダー
その通り。疑って、相談。それが、会社を守るんだよ[p]
@jump target="*Q5_end"
*Q5_ng
[cm]
[playse storage="se_wrong.mp3"]
[eval exp="f.wrong_today.push('フィッシング')"]
#先輩
相手のフェイントに、引っかかったな！[p]
あやしいメールは、開かない、返さない。まず、相談だぜ！[p]
*Q5_end

;定例：チームの打ち合わせ。お客さまへのお知らせ文を、AIで作る
[bg storage="bg_meeting_room.gif" time="500"]
[eval exp="f.hud_time = '16:00'; f.hud_place = '定例'"]
[call storage="system/hud.ks"]

#リーダー
16時は、チームの定例。今週のお知らせ文を、みんなで確認するよ[p]

;――学ぶ：AIの文章（ハイパーAIの紹介 → 先輩）――
#先輩
そこで、うちの秘密兵器を紹介するぜ。ハイパーAIだ！[p]
#AI
はじめまして。文章作成も、調べものも、おまかせください。私の正確さは、100%です[p]
#おまえ
（100%……？）[p]
#AI
さっそく、お客さまへの、お知らせメールを作りました。「4月31日に、点検を行います」[p]
#おまえ
……4月って、30日までですよね[p]
#先輩
これだ！ AIは便利だが、たまに、それっぽいウソを書く。だから、使う人が、必ず確認する[p]
道具の責任は、使う人にあるんだぜ！[p]
[eval exp="f.terms['生成AI'] = '文章や絵を作るAI。便利だが、まちがいも書くので、人が確認してから使う'; f.toast = '用語図鑑に「生成AI」を記録した'"]
[call storage="system/toast.ks"]

;Q6 生成AI（会話：AIの文章は、使う人が必ず確認する）
[eval exp="f.term_q += 1"]
[playse storage="se_quiz_question.mp3"]
#
【Q6】AIが、お客さま宛ての文章を作ってくれた。どうする？
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="190"  width="900"  y="110"  text="正確さ100%らしいので、そのまま送る"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="190"  width="900"  y="190"  text="内容を自分で確認してから送る"        target="*Q6_ok"  ]
[s]
*Q6_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.ai_ok += 1"]
#先輩
よし！ その習慣が、いちばん大事だぜ！[p]
#AI
……私の正確さは、99%に、修正します[p]
@jump target="*Q6_end"
*Q6_ng
[cm]
[playse storage="se_wrong.mp3"]
[eval exp="f.wrong_today.push('生成AI')"]
#リーダー
4月31日の点検に、お客さまが来ちゃうね……[p]
AIの文章は、下書き。送る前に、人が確認する。それだけ、覚えておこうね[p]
*Q6_end

;=========================================
; 【日報】今日やったことをまとめて、提出する
;=========================================
[bg storage="bg_team_desk.gif" time="500"]
[eval exp="f.hud_time = '17:30'; f.hud_place = '日報'"]
[call storage="system/hud.ks"]
#先輩
試合終了！ 最後に「日報」を書くぜ。今日やったことを、1日1枚にまとめるんだ[p]
[call storage="system/nippo.ks"]
;今日の正解率で、先輩のひと言が変わる
[if exp="f.day_rate >= 0.8"]
#先輩
お仕事は全部完了、判断もほぼ完ぺき！ 初日から、MVPだぜ！[p]
[elsif exp="f.day_rate >= 0.5"]
#先輩
いい日報だ！ 見直す用語は、今夜、机で復習しとけよ！[p]
[else]
#先輩
ドンマイだ！ 見直す用語が多い日は、伸びしろが多い日だぜ！[p]
[endif]


;=========================================
; 【終業後】誰と過ごすか（信頼度）
;=========================================
[bg storage="bg_office_evening.gif" time="500"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]
[eval exp="f.hud_time = '18:00'; f.hud_place = '退社'"]
[call storage="system/hud.ks"]
#
初日の仕事が、終わった。外は、もう夕焼けだ。[p]

;選択肢1：同期の信頼度＋1
;選択肢2：先輩の信頼度＋1
;選択肢3：リーダーの信頼度＋1
#
誰と、少し話していく？
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="290"  width="700"  y="110"  text="同期と、帰り道を歩く"      target="*c2_douki"   ]
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="290"  width="700"  y="190"  text="先輩に、今日のお礼を言う"  target="*c2_senpai"  ]
[glink  color="black"  storage="ch1_3/scene1_1.ks"  size="24"  x="290"  width="700"  y="270"  text="リーダーに、質問をする"    target="*c2_leader"  ]
[s]

*c2_douki
[cm]
;帰り道なので、夜の道の背景にする
[bg storage="bg_street_night.gif" time="500"]
#同期
今日は、ありがとな！ 明日も、ドアには気をつけるぜ！[p]
#おまえ
まず、ドアに近づかないで[p]
[eval exp="f.t_douki += 1; f.toast = '同期の信頼度が上がった！'"]
[call storage="system/toast.ks"]
@jump target="*c2_end"

*c2_senpai
[cm]
#先輩
礼なんていらねェ！ ……でも、悪くない気分だぜ！ 明日も、全力で走るぞ！[p]
#おまえ
（明日の練習メニューが、増えた気がする）[p]
[eval exp="f.t_senpai += 1; f.toast = '先輩の信頼度が上がった！'"]
[call storage="system/toast.ks"]
@jump target="*c2_end"

*c2_leader
[cm]
#リーダー
いい質問だね。わからないことを聞けるのは、立派な才能だよ[p]
……あ、今日のこと、ここで保存しとく？[p]
#おまえ
（この人がリーダーなら、なんだか安心する……のかな）[p]
[eval exp="f.t_leader += 1; f.toast = 'リーダーの信頼度が上がった！'"]
[call storage="system/toast.ks"]

*c2_end


;=========================================
; 【自宅】画面の物をクリックして、行動を選ぶ
;=========================================
[call storage="system/home.ks"]

;次の日へ
@jump storage="ch1_3/scene1_2.ks"
