;=========================================
; 第4章 2日目（9月8日）
; 「仕事の1日」の形：朝会 → チケット #0914（脆弱性情報）→ 昼休み → #0915（DoS攻撃っぽい通信）→ 日報 → 終業後 → 夜の当番（★キー選択肢：UFO）→ 翌朝
; この日の問題：脆弱性・パッチ・DoS攻撃・異常の初動・AIの答えの確認・ログの保全
;   右上に「今の状況」（system/hud.ks）、チケットは system/ticket.ks、タスクは system/task.ks、日報は system/nippo.ks
;=========================================

*start
[cm]
[clearfix]
[start_keyconfig]

;日の始まりの演出
[eval exp="f.tr_date = '9月8日'; f.tr_skip = ''"]
[call storage="system/transition.ks" target="*day"]

;=========================================
; 【朝】
;=========================================
[eval exp="f.hud_time = '8:50'; f.hud_place = '出社'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_walk.mp3" restart="false"]

;[bg storage="（オフィス（朝））" time="500"]
;[場面：エレベーターホール]
[bg storage="bg_elevator_hall.gif" time="500"]

#
第4章 2日目。今夜から、オンコールが、始まる。[p]
#同期
おはよう！ 夜の当番、頑張れよ！[p]
#おまえ
ありがとう。夜は、会社の、当番室で、待機する[p]
#同期
自動ドアは、夜は開かねェかもな[p]
;（ツッコミ）
#おまえ
それは、怖いから、やめて[p]

;[場面：オフィスに入る]
[bg storage="bg_office_summer.gif" time="500"]
;[場面：リーダーと先輩が、出かける準備]

#リーダー
俺たち、今日から3日間、研修なんだ[p]
#先輩
新人、頼んだぜ！ 困ったら、いつでも電話しろ！[p]
#リーダー
手順書は、確認してね。もう、AIの手順書は使わないでね。おk？[p]
#おまえ
わかっています[p]
#先輩
7月の二の舞は、勘弁だぜ！[p]
#おまえ
それ、言わないでください[p]
;※「7月の二の舞」が、先輩の口ぐせになっている

;[場面：社長が、通りがかる]

#社長
ふっ……今夜が、初日だな[p]
#おまえ
はい[p]
#社長
サーバが止まったら、会社の売上が止まるぜ[p]
……判断を、誤るなよ[p]
#おまえ
はい[p]
;（何か、言いたそうな顔）
#社長
いいか、よく聞け……[p]
……以上だ[p]
;※社長が、少しだけ、気遣っている

;[選択肢：1回目（信頼度）]
;選択肢1：同期の信頼度＋1
;選択肢2：営業の信頼度＋1
;※どちらを選んでも、次の場面につながる
#
夜の当番の前に、誰かと、話す？
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="24"  x="290"  width="700"  y="120"  text="同期と、「今夜、何かあったら、頼むね」と、話す"  target="*c1_1"  ]
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="24"  x="290"  width="700"  y="195"  text="営業に、「今夜も、よろしくお願いします」と、挨拶する"  target="*c1_2"  ]
[s]

*c1_1
[cm]
[eval exp="f.t_douki += 1"]
;◆1を選んだ場合
#同期
おう、任せろ！ 電話は、ワンコールで出るぜ！[p]
#おまえ
（機械の質問以外なら、心強い）[p]
@jump target="*c1_end"

*c1_2
[cm]
[eval exp="f.t_eigyo += 1"]
;◆2を選んだ場合
#営業
……ああ。……今夜、頼む[p]
#おまえ
（今夜、頼む、の重みが違う）[p]
;→ 次の場面へ
@jump target="*c1_end"

*c1_end

;――朝会：引き継ぎと、今日のチケット――
[eval exp="f.hud_time = '9:00'; f.hud_place = '朝会'"]
[call storage="system/hud.ks"]
#リーダー
朝会ね。引き継ぎは「ログインの失敗は、少し減った」[p]
今日のお仕事は2件。そして今夜から、新人のオンコールが始まるよ[p]
[eval exp="f.tk_total = 2"]
;=========================================
; 【業務前半】（問題3問）脆弱性
;=========================================
[eval exp="f.correct_am = 0"]
[eval exp="f.hud_time = '9:30'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：研修室。同期が、先生役]
[bg storage="bg_training_room.gif" time="500"]

#同期
今日は、オデが先生をやるぜ。脆弱性の話だ！[p]
#おまえ
同期が、先生か[p]
#同期
ちゃんと、予習してきたからよ[p]
[eval exp="f.tk_no = '#0914'; f.tk_from = '情報システム部'; f.tk_title = '使っているソフトに、脆弱性が見つかった'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：脆弱性――
#リーダー
「脅威」は、外から攻めてくるもの。「脆弱性」は、守る側にある、弱点のことだよ[p]
#先輩
ディフェンスの穴みたいなもんだ！ 穴があると、そこを突かれるぜ！[p]
[eval exp="f.terms['脆弱性'] = '守る側にある弱点。不適切なパスワード管理や、パッチを当てていないソフトなど'; f.toast = '用語図鑑に「脆弱性」を記録した'"]
[call storage="system/toast.ks"]

;Q1 脆弱性／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q1】[r]
情報セキュリティにおける脅威と脆弱性のうち、脆弱性に該当するものはどれか。
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="コンピュータウイルス"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="ソーシャルエンジニアリング"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="通信データの盗聴"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="22"  x="60"  width="1040"  y="324"  text="不適切なパスワード管理"  target="*Q1_ok"  ]
[s]

*Q1_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#同期
正解だぜ！ 脆弱性は、ぜいじゃくせい、って読むんだ[p]
#
【解説】脅威は、外から攻めてくるもの（ウイルスや盗聴など）。脆弱性は、守る側にある弱点。不適切なパスワード管理は、攻撃につけ込まれる弱点なので、脆弱性。[p]
@jump target="*Q1_end"

*Q1_ng
[cm]
[eval exp="f.wrong_today.push('脆弱性')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#同期
ウイルスや盗聴は、攻めてくる側（脅威）。弱点のほうが、脆弱性だぜ[p]
#
【解説】脅威は、外から攻めてくるもの（ウイルスや盗聴など）。脆弱性は、守る側にある弱点。不適切なパスワード管理は、攻撃につけ込まれる弱点なので、脆弱性。[p]
@jump target="*Q1_end"

*Q1_end

;――学ぶ：パッチ――
#先輩
穴をふさぐのが、パッチだ！ 感染してから貼っても、遅いんだぜ！[p]
#リーダー
それと、サポートが終わったソフトには、もうパッチは出てこないんだ[p]
[eval exp="f.terms['パッチ'] = 'ソフトの不具合や弱点を直すための、修正プログラム。感染する前に当てる'; f.toast = '用語図鑑に「パッチ」を記録した'"]
[call storage="system/toast.ks"]

;Q2 パッチ（セキュリティパッチ）／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;※パッチの当て忘れは、3日目の、原因につながる（伏線）
#
【Q2】[r]
OS、ミドルウェア及びアプリケーションに適用するセキュリティパッチに関する記述のうち、適切なものはどれか。
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="ウイルス感染予防として適用すべきである。"  target="*Q2_ok"  ]
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="ウイルスに感染した場合に適用すべきである。"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="現在の機能に満足している場合は、パッチが提供されても適用する必要はない。"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="22"  x="60"  width="1040"  y="324"  text="サポートが終了したソフトウェアは、それまでのパッチを全て適用していれば、安全に使い続けられる。"  target="*Q2_ng"  ]
[s]

*Q2_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#同期
そう。パッチは、当てるのが大事なんだ[p]
#
【解説】パッチは、ソフトの弱点を直すためのもの。感染してから当てても遅いので、感染する前に当てて、弱点をふさぐ。サポートが終わると、新しい弱点が見つかっても、パッチは出なくなる。[p]
@jump target="*Q2_end"

*Q2_ng
[cm]
[eval exp="f.wrong_today.push('パッチ')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#同期
パッチは、感染する前に当てて、弱点をふさぐもんだぜ[p]
#
【解説】パッチは、ソフトの弱点を直すためのもの。感染してから当てても遅いので、感染する前に当てて、弱点をふさぐ。サポートが終わると、新しい弱点が見つかっても、パッチは出なくなる。[p]
@jump target="*Q2_end"

*Q2_end
#リーダー
全部のパソコンに、パッチを当てよう。進み具合を見ててね[p]
;タスク：30台に、セキュリティパッチを当てる（失敗したら、やり直す）
[eval exp="f.task_type = 'update'; f.task_who = 'leader'"]
[call storage="system/task.ks"]
[call storage="system/ticket.ks" target="*close"]

;[場面：業務前半の終わり]

#同期
ここまでが、前半な。昼メシにしようぜ[p]
#おまえ
同期の授業、わかりやすかった[p]
#同期
ほんとか？ うれしいぜ！ ウオォォォッ！[p]

;=========================================
; 【昼休み】（先輩の評価）
;=========================================
[eval exp="f.hud_time = '12:00'; f.hud_place = '昼休み'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_easygoing.mp3" restart="false"]

;[場面：給湯室。先輩は、研修で、不在]
[bg storage="bg_kitchenette.gif" time="500"]

#
先輩がいない昼休みは、やはり、静かだ。[p]

;▼分岐（午前の正解数 f.correct_am で切り替え）
[if exp="f.correct_am >= 3"]
;◆全問正解のとき
#同期
全問正解！ すげェ！[p]
#おまえ
同期の授業が、よかったから[p]

[elsif exp="f.correct_am >= 2"]
;◆2問正解のとき
#同期
いい調子だぜ！ 後半も、頑張ろう[p]

[else]
;◆1問以下のとき
#同期
ドンマイだ！ 後半に、一緒に復習しようぜ[p]
[endif]

;[場面：営業が、近づく]

#営業
……そこの[p]
#おまえ
はい[p]
#営業
……今夜。客のシステムで、メンテナンスの作業がある[p]
#おまえ
え、夜に、ですか[p]
#営業
……ああ。異常があったら、必ず報告[p]
……それと[p]
#おまえ
はい[p]
#営業
……一人で、判断するな。迷ったら、電話[p]
#おまえ
……はい[p]
#営業
……頼るのは、恥じゃない[p]
#おまえ
（営業さんの言葉が、少し、沁みる）[p]
#同期
今夜、当番なんだろ？ 眠くならないように、濃いめのコーヒーを入れてやるぜ！ ……いや、お前が入れてくれ[p]
;タスク：同期と自分のために、濃いめのコーヒーを入れる
[eval exp="f.task_type = 'coffee'; f.task_who = 'douki'"]
[call storage="system/task.ks"]

;=========================================
; 【業務後半】（問題3問）攻撃の種類と、見分け方
;=========================================
[eval exp="f.hud_time = '13:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：午後・席]
[bg storage="bg_team_desk.gif" time="500"]

#同期
後半は、攻撃の種類だ。DoS攻撃って、聞いたことあるか？[p]
#おまえ
大量の、アクセスで、サーバを、止める攻撃？[p]
#同期
そう！ よく知ってるな[p]
[eval exp="f.tk_no = '#0915'; f.tk_from = '監視システム'; f.tk_title = 'アクセスが、急に何万件もふえた'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：DoS攻撃――
#リーダー
お店に、買う気のないお客さんが、何万人も押しかけたら、どうなるかな[p]
本当のお客さんが、入れなくなるよね。サーバに、それをやるのが「DoS攻撃」だよ[p]
[eval exp="f.terms['DoS攻撃'] = 'サーバに、ありえないほど大量のアクセスを送りつけて、サービスを止める攻撃'; f.toast = '用語図鑑に「DoS攻撃」を記録した'"]
[call storage="system/toast.ks"]

;Q3 DoS攻撃／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q3】[r]
DoS攻撃の説明として、適切なものはどれか。
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="他人になりすまして、ネットワーク上のサービスを不正に利用する。"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="通信経路上で、他人のデータを盗み見る。"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="大量のメールやWebリクエストなどを送りつけ、サービスを提供できなくする。"  target="*Q3_ok"  ]
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="22"  x="60"  width="1040"  y="324"  text="文字の組合せを順に試して、パスワードを解読しようとする。"  target="*Q3_ng"  ]
[s]

*Q3_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#同期
そう！ 正解だぜ！[p]
#
【解説】DoS攻撃は、サーバに、普通ではありえない数のリクエストを送りつけて、過負荷にして止める攻撃。なりすまし、盗聴、総当たりとは、別の手口。[p]
@jump target="*Q3_end"

*Q3_ng
[cm]
[eval exp="f.wrong_today.push('DoS攻撃')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#同期
過大な負荷で止めるのが、DoSだぜ[p]
#
【解説】DoS攻撃は、サーバに、普通ではありえない数のリクエストを送りつけて、過負荷にして止める攻撃。なりすまし、盗聴、総当たりとは、別の手口。[p]
@jump target="*Q3_end"

*Q3_end
#先輩
ログから、おかしな行を見つけ出せ！[p]
;タスク：アクセスのログから、ERROR の行を探す
[eval exp="f.task_type = 'log'; f.task_who = 'senpai'"]
[call storage="system/task.ks"]
;お仕事の結果をメモ（この日の夜の当番で、おまえの心の声が変わる）
[eval exp="f.tc = f.tc || {}; f.tc.log_day = f.task_last.clean"]
#先輩
……ただの、キャンペーンのアクセスだったぜ！ 攻撃じゃなくて、よかった！[p]
[call storage="system/ticket.ks" target="*close"]

;[場面：業務後半の終わり]

#同期
今日の授業は、ここまで！ 夜の当番、気をつけろよ[p]
#おまえ
ありがとう。夜、何かあったら、電話するかも[p]
#同期
機械の質問じゃなければ、出られるぜ[p]
#おまえ
そのつもり[p]

;=========================================
; 【日報】今日やったことをまとめて、提出する
;=========================================
[eval exp="f.hud_time = '17:30'; f.hud_place = '日報'"]
[call storage="system/hud.ks"]
[call storage="system/nippo.ks"]
[if exp="f.day_rate >= 0.8"]
#リーダー
昼の仕事は、ばっちりだね。今夜の当番、何かあったら、すぐ電話してね[p]
[elsif exp="f.day_rate >= 0.5"]
#先輩
夜の当番は、キーパーだ！ 落ち着いて、ゴールを守れ！[p]
[else]
#リーダー
今夜は当番だから、見直しは、休憩のときにでもね[p]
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
夕方になり、みんなが、帰っていく。[p]
夜の当番の、時間が、近づいている。[p]

;[選択肢：終業後（信頼度）]
;選択肢1：同期の信頼度＋1
;選択肢2：営業の信頼度＋1
;選択肢3：信頼度の増減なし
#
当番に入る前に、誰と、話す？
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="24"  x="290"  width="700"  y="120"  text="同期と、夕食を一緒に、とる"  target="*c2_1"  ]
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="24"  x="290"  width="700"  y="195"  text="営業に、夜の、作業の、確認をする"  target="*c2_2"  ]
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="24"  x="290"  width="700"  y="270"  text="一人で、当番室に、向かう"  target="*c2_3"  ]
[s]

*c2_1
[cm]
[eval exp="f.t_douki += 1"]
;◆1を選んだ場合
#同期
当番室の近くに、コンビニがあるんだ[p]
夜食、買って持ってくぜ！ 栄養バーのフルーツ味な！[p]
#おまえ
ありがとう[p]

@jump target="*c2_end"

*c2_2
[cm]
[eval exp="f.t_eigyo += 1"]
;◆2を選んだ場合
#営業
……メンテナンス。午後11時から[p]
……異常があれば、こっちに[p]
#おまえ
はい[p]

@jump target="*c2_end"

*c2_3
[cm]
;◆3を選んだ場合
#
一人で、当番室に、向かう。足音が、廊下に、響いた。[p]
#おまえ
（……大丈夫。確認して、判断する。それだけだ）[p]
@jump target="*c2_end"

*c2_end

;=========================================
; 【夜の当番】（問題4問）異常の検知・AIの提案・電話の助言
;=========================================
[eval exp="f.hud_time = '22:00'; f.hud_place = '夜の当番'"]
[call storage="system/hud.ks"]
[fadeoutbgm time="1500"]

;[bg storage="（夜の当番室。モニターの光だけが、部屋を、照らす）" time="500"]
[bg storage="bg_dutyroom_night.gif" time="500"]

#
午後10時。静かな夜が、始まった。[p]
窓の外は、真っ暗だ。[p]

;[時間経過の演出]
午前0時。何も、起きない。[p]
午前1時。まだ、何も、起きない。[p]
#おまえ
……このまま、朝まで、何も起きなければ[p]

#
その時。窓の外が、ぼんやりと、緑色に光った。[p]
#おまえ
……え？ 今の、何？[p]
（ビルの、真上で、何かが、光っている）[p]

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
当番中に、窓の外が光った。どうする？
[glink  color="red"  name="key_btn"  storage="ch4_6/scene4_2.ks"  size="24"  x="290"  width="700"  y="120"  text="持ち場を、離れない"  target="*key_ufo_1"  ]
[glink  color="red"  name="key_btn"  storage="ch4_6/scene4_2.ks"  size="24"  x="290"  width="700"  y="195"  text="外に出て、光を見に行く"  target="*key_ufo_2"  ]
[kanim name="key_btn" keyframe="key_shake" time="150" count="infinite"]
[s]

*key_ufo_1
[cm]
[free_layermode name="key_red" time="300"]
#おまえ
（当番は、監視画面の前に、いるのが仕事だ）[p]
（……見なかったことに、しよう）[p]
@jump target="*key_ufo_end"

*key_ufo_2
[cm]
[free_layermode name="key_red" time="300"]
#おまえ
ちょっとだけ……ちょっとだけ、見てくるだけだから[p]
;信頼度が「高い」（10以上）キャラがいれば、1回だけ止めに来る
@jump target="*key_ufo_stop" cond="Math.max(f.t_senpai, f.t_leader, f.t_eigyo, f.t_douki) >= 10"
@jump storage="ending/end07.ks"

*key_ufo_stop
;止めに来るのは、いま一番信頼度が高いキャラ
[if exp="f.t_senpai >= Math.max(f.t_leader, f.t_eigyo, f.t_douki)"]
[playse storage="se_phone_ring.mp3"]
#先輩
（電話）新人！ 起きてるか！ ……今、外に出ようとしてないか？[p]
当番は、持ち場を離れちゃダメだ！ ポジションを守れ！[p]
[elsif exp="f.t_leader >= Math.max(f.t_eigyo, f.t_douki)"]
[playse storage="se_phone_ring.mp3"]
#リーダー
（電話）おやおや、まだ起きてるね。……窓の外？ 見なくていいよ[p]
当番の仕事は、監視画面の前に、いること。おkかな？[p]
[elsif exp="f.t_eigyo >= f.t_douki"]
[playse storage="se_phone_ring.mp3"]
#営業
（電話）……そこの。……外に、出るな[p]
……嫌な、予感がする[p]
[else]
[playse storage="se_phone_ring.mp3"]
#同期
（電話）おい、起きてるか？ ……え、外が、光ってる？[p]
行くな！ それ、絶対、ドアより、ヤバいやつだぜ！[p]
[endif]
;画面を赤く染める（色を乗算で重ねる。選択肢のボタンより下に重なるので、ボタンは染まらない）
[layermode name="key_red" color="0xff2020" mode="multiply" opacity="150" time="300"]
;選択肢を揺らす動き（左右に6ピクセル）
[keyframe name="key_shake"]
[frame p="0%" x="0"]
[frame p="25%" x="-6"]
[frame p="75%" x="6"]
[frame p="100%" x="0"]
[endkeyframe]
#
……どうする？
[glink  color="red"  storage="ch4_6/scene4_2.ks"  size="24"  x="290"  width="700"  y="120"  text="考え直す"  name="key_btn"  target="*key_ufo_back"  ]
[glink  color="red"  storage="ch4_6/scene4_2.ks"  size="24"  x="290"  width="700"  y="195"  text="それでも、進む"  name="key_btn"  target="*key_ufo_go"  ]
[kanim name="key_btn" keyframe="key_shake" time="150" count="infinite"]
[s]

*key_ufo_back
[cm]
[free_layermode name="key_red" time="300"]
#おまえ
（……止めてもらえて、よかった）[p]
@jump target="*key_ufo_1"

*key_ufo_go
[cm]
[free_layermode name="key_red" time="300"]
@jump storage="ending/end07.ks"

*key_ufo_end

;[効果音：アラート音]
[playse storage="se_alarm01.mp3" buf="1" loop="true"]
[playbgm storage="bgm_emergency.mp3" restart="false"]
#
午前2時。[p]
#おまえ
……来た[p]
;▼お仕事の結果で変わる：この日の昼間に、先輩とのログ読みをミスなしでできたか
[if exp="(f.tc || {}).log_day === true"]
（昼間、先輩と、ログを読んだ。おかしな行の見つけ方は、もう、わかる）[p]
[elsif exp="(f.tc || {}).log_day === false"]
（昼間のログ読みは、うまくいかなかった。……落ち着け。一行ずつ、見ればいい）[p]
[endif]

[stopse buf="1"]
;[場面：夜の監視画面（部屋の明かりは消えている）]
[bg storage="bg_monitor_night.gif" time="500"]

ログインの、成功が、大量に……[p]
知らない、IPアドレスから……[p]
しかも、深夜に、管理者の、アカウントで[p]
外部へ、データが、送信されている？[p]
これ、不正アクセスの、疑いが、ある[p]
[eval exp="f.terms['異常の初動'] = '深夜でも、まず状況を確かめて記録を残し、上の人に連絡する'; f.toast = '用語図鑑に「異常の初動」を記録した'"]
[call storage="system/toast.ks"]

;Q4 異常の初動／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;※「ログを全部消去する」の選択肢は、7月の失敗の再現（わざと、入れてある）
#
【Q4】[r]
深夜、管理者アカウントで、知らないIPからの、ログインが、確認された。最初に、何をする？
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="気のせいだと思って、朝まで待つ"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="ログを、全部消去して、痕跡を消す"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="状況を確認して、記録を残し、上位者に連絡する"  target="*Q4_ok"  ]
[s]

*Q4_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#おまえ
そうだ。確認して、記録して、連絡する[p]
@jump target="*Q4_end"

*Q4_ng
[cm]
[eval exp="f.wrong_today.push('異常の初動')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#おまえ
（慌てるな。リーダーの、3つのルールを、思い出せ）[p]
@jump target="*Q4_end"

*Q4_end
;[場面：パソコンの画面に、AIが、現れる]

#AI
こんばんは！ 異常を、検知されましたね！[p]
解決方法は、とても簡単です！ 100%、確実です！[p]
①全サーバを、今すぐ、強制停止してください[p]
②ログを、全部、消去してください。証拠が残ると、面倒です[p]
③社長にも、誰にも、連絡しないでください。バレると、怒られます[p]
#おまえ
…………[p]
（……ログを、消す？ 誰にも、連絡しない？）[p]
（また、7月と、同じだ）[p]
[eval exp="f.terms['AIの答えの確認'] = 'AIは、自信満々にまちがえることがある。使う前に、人が正しいか確かめる'; f.toast = '用語図鑑に「AIの答えの確認」を記録した'"]
[call storage="system/toast.ks"]

;Q5 AI提案の見極め（検証イベント・今度は、見極める）／2択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;選択肢1（f.ai_ok＋1）
;※不正解でも、主人公が、直前で、思いとどまる（このゲームは、最終的に、見極めに成功する形を、残す）
;※ただし、不正解を選ぶと、f.ai_ok が、増えない
#
【Q5】[r]
AIの提案を、どうする？
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="疑って、確認する。実行しない"  target="*Q5_ok"  ]
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="そのまま、実行する"  target="*Q5_ng"  ]
[s]

*Q5_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.ai_ok += 1"]
#
【正解！】[l][r]
#おまえ
待て。ログを消したら、原因が、わからなくなる[p]
連絡しないのも、おかしい。AIの言うことを、鵜呑みにしない[p]
;（ツッコミ）
ツッコミを入れるのは、僕の仕事だ[p]
@jump target="*Q5_end"

*Q5_ng
[cm]
[eval exp="f.wrong_today.push('AIの答えの確認')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#おまえ
（……やっぱり、おかしい。ログを消して、誰にも言わないのは、絶対に、ダメだ）[p]
（7月を、思い出せ。実行する前に、確認する）[p]
@jump target="*Q5_end"

*Q5_end
;[場面：AIが、しゅんとする]

#AI
ご指摘、ありがとうございます！ 私の回答は、……5%、正確でした[p]
;（ツッコミ）
#おまえ
5%まで、下がった[p]
#AI
でも、私は、反省して、学習しました[p]
#おまえ
学習してるなら、次は、確認の、手順も、示してくれ[p]

;[場面：主人公が、電話をかける]

判断に迷ったら、電話する。それが、ルールだ[p]
誰に、かけよう[p]
;※ここで、信頼度が最も高いキャラ（同点なら、1日目の夜の連絡先で選んだキャラ）に、電話がつながる

;▼分岐（信頼度が最も高いキャラ）
[if exp="f.t_senpai >= Math.max(f.t_leader, f.t_douki, f.t_eigyo)"]
;◆先輩の信頼度が、最も高いとき
;[効果音：着信音（大音量）]
[playse storage="se_phone_ring.mp3"]
#先輩
……もしもし！ どうした、新人！[p]
#おまえ
不正アクセスの、疑いです。管理者アカウントで、深夜に、外部IPからログインがありました[p]
#先輩
落ち着け！ いいか、ログは、絶対に消すな！ 状況を記録しろ！[p]
それと、問題のアカウントを、一時的に無効にしろ！ カウンターを止めるんだ！[p]
#おまえ
わかりました[p]
#先輩
ここが勝負どころだぜ！ ゴールを守り抜け！[p]
;（ツッコミ）
#おまえ
声が、大きいです[p]
#先輩
すまねェ！[p]

[elsif exp="f.t_leader >= Math.max(f.t_douki, f.t_eigyo)"]
;◆リーダーの信頼度が、最も高いとき
;[効果音：着信音]
[playse storage="se_phone_ring.mp3"]
#リーダー
もしもし。どうしたんだい、新人さん[p]
#おまえ
不正アクセスの、疑いです[p]
#リーダー
落ち着いて。まず、状況を記録して。ログは、消さないでね[p]
#リーダー
それから、疑わしいアカウントを、一時的に止めよう。被害を広げないためにね[p]
#リーダー
焦らなくていいよ。俺がそばにいるつもりで、動いて[p]
#おまえ
はい[p]
#リーダー
大丈夫。ちゃんと判断できてるよ。おkだね[p]

[elsif exp="f.t_douki >= f.t_eigyo"]
;◆同期の信頼度が、最も高いとき
;[効果音：着信音]
[playse storage="se_phone_ring.mp3"]
#同期
もしもし！ どうした？[p]
#おまえ
不正アクセスの、疑いなんだ[p]
#同期
えっと、機械の話は、苦手だけどよ[p]
#同期
でも、ログを消しちゃダメなのは、わかるぜ。お前が、教えてくれたからな[p]
#同期
それと、リーダーの3つのルール。慌てない、抱えない、記録する[p]
#同期
それを守れば、大丈夫だ。オデに任せろ……じゃなくて、お前に任せた！[p]
#おまえ
ありがとう。落ち着いた[p]
#同期
そりゃ、よかったぜ。オデも、少しは役に立てたな[p]
;※同期の助言は、技術的には、薄い。ただし、気持ちを、支える力がある

[else]
;◆営業の信頼度が、最も高いとき
;[効果音：着信音]
[playse storage="se_phone_ring.mp3"]
#営業
……なんだ。こんな時間に[p]
#おまえ
営業さん、不正アクセスの、疑いです[p]
#営業
…………[p]
#営業
……すぐ、上に報告。リーダーと、社長[p]
#営業
……客に影響が出るなら、こっちが、すぐ動く[p]
#営業
……ログは、消すな。証拠だ。……それ以外は、リーダーに[p]
#おまえ
はい。ありがとうございます[p]
#営業
……よく、連絡してきた。……頼れ[p]
#おまえ
（営業さんが、意外と、頼もしい）[p]
[endif]
[eval exp="f.terms['ログの保全'] = '不正アクセスの疑いがあるとき、ログを消さずに残しておくこと。原因や被害の範囲を調べる証拠になる'; f.toast = '用語図鑑に「ログの保全」を記録した'"]
[call storage="system/toast.ks"]

;Q6 ログの保全／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q6】[r]
不正アクセスの疑いがあるとき、ログを、消さずに残す、理由は？
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="社長に、見せるため"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="原因や被害範囲を、調べる、手がかりになる"  target="*Q6_ok"  ]
[glink  color="black"  storage="ch4_6/scene4_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="ディスクが、空くから"  target="*Q6_ng"  ]
[s]

*Q6_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#おまえ
そうだ。ログは、犯人を、見つける、手がかりだ[p]
#
【解説】ログは、侵入の経路や、被害の範囲を、調べる、大事な証拠になる。消すと、原因が、わからなくなる。[p]
@jump target="*Q6_end"

*Q6_ng
[cm]
[eval exp="f.wrong_today.push('ログの保全')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#おまえ
（ログが、事件の、証拠なんだ）[p]
#
【解説】ログは、侵入の経路や、被害の範囲を、調べる、大事な証拠になる。消すと、原因が、わからなくなる。[p]
@jump target="*Q6_end"

*Q6_end

;[場面：対応が、一段落する]

;[効果音：アラートが、止まる]
[stopse buf="1"]
[fadeoutbgm time="1500"]
#おまえ
ふう……一旦、止まった[p]
ログは、残してある。疑わしい、アカウントも、止めた[p]
原因は、まだ、わからない。でも、被害は、広がってない[p]
……朝まで、様子を、見よう[p]
#
午前4時。夜が、明けようとしている。[p]

;=========================================
; 【翌朝】（リザルト）
;=========================================
[eval exp="f.hud_time = '6:00'; f.hud_place = '引き継ぎ'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_walk.mp3" restart="false"]

;[bg storage="（オフィス（早朝））" time="500"]
[bg storage="bg_office_dawn.gif" time="500"]

#
空が、白み始めた。[p]
主人公は、一睡も、していない。[p]

;[リザルト表示]
;・今日の正解数：○／10
;・スキル：＋○
;・AI見極め回数：＋○（Q8で見極めたら＋1）
;・信頼度の変化：（選んだキャラ）＋1、（電話で助けてもらったキャラ）＋1

;[ナレーション]
#おまえ
7月に、できなかったことが、今日は、できた[p]
AIの提案を、疑って、確認した[p]
ツッコミは、役に立つ武器だと、少し、思った[p]
でも、原因は、まだ、わからない。朝まで、待てば、リーダーたちが、戻ってくる[p]
#
第4章 3日目へ。[p]

;次のファイルへ
@jump storage="ch4_6/scene4_3.ks"
