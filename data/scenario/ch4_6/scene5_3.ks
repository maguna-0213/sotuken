;=========================================
; 第5章 3日目（11月11日）
; 「仕事の1日」の形：朝会 → チケット #1123（バックアップの設計）→ 昼休み → #1124（個人情報の暗号化と、復元テスト）→ 日報 → 終業後 → 自宅
; この日の問題：増分バックアップ・バックアップの保管場所・復元テスト・公開鍵暗号方式・個人情報の保管・リストア
;   右上に「今の状況」（system/hud.ks）、チケットは system/ticket.ks、タスクは system/task.ks、日報は system/nippo.ks
;=========================================

*start
[cm]
[clearfix]
[start_keyconfig]

;日の始まりの演出
[eval exp="f.tr_date = '11月11日'; f.tr_skip = ''"]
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
第5章 3日目。昨日の、自動化の成果が、早速、出ている。[p]

;[場面：営業が、携帯を見ながら、近づく]

#営業
……そこの。今朝の、サーバ状況の報告メール。届いた[p]
#おまえ
はい。自動で、送られました[p]
#営業
……内容も、正確。……やるな[p]
#おまえ
ありがとうございます[p]
#営業
……客にも、そのまま転送した[p]
#おまえ
えっ、お客様にも！[p]
#営業
……評判、よかった。……調子に乗るな[p]
#おまえ
（営業さんから、褒められるのが、日常に、なってきた）[p]

;[場面：リーダーが、少し、いつもと違う雰囲気で、近づく]

#リーダー
新人さん、今日は、大事なお勉強の日だね[p]
#おまえ
はい。バックアップ、ですよね[p]
#リーダー
そう。……あのさ[p]
俺がバックアップにうるさい理由、あとで話すよ[p]
#おまえ
理由、ですか[p]
#リーダー
うん。聞いてくれるかい？[p]
#おまえ
もちろんです[p]
#リーダー
ありがとう。それは、昼休みにね。……大事な話の前だから、保存しとく？[p]
#おまえ
（今日の「保存しとく？」は、いつもより、少しだけ真剣な声だった）[p]
;[選択肢：1回目（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：同期の信頼度＋1
;選択肢3：リーダーの信頼度＋1
;※どれを選んでも、次の場面につながる
#
朝のうちに、誰と話す？
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="24"  x="290"  width="700"  y="120"  text="先輩と、今日の作業の段取りを、確認する"  target="*c1_1"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="24"  x="290"  width="700"  y="195"  text="同期と、昨日の、自動化の復習を、する"  target="*c1_2"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="24"  x="290"  width="700"  y="270"  text="リーダーに、「今日、何を、準備しておけば、いいですか」と、聞く"  target="*c1_3"  ]
[s]

*c1_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
段取り八分だぜ！ 試合前のミーティングで、勝負は決まる！[p]
#おまえ
（今日も、サッカーだ）[p]
@jump target="*c1_end"

*c1_2
[cm]
[eval exp="f.t_douki += 1"]
;◆2を選んだ場合
#同期
昨日のcronな、オデ、夢に出てきたぜ。* * * * *って[p]
#おまえ
（それは、毎分うなされる夢だ）[p]
@jump target="*c1_end"

*c1_3
[cm]
[eval exp="f.t_leader += 1"]
;◆3を選んだ場合
#リーダー
準備かい？ メモと、復元の手順書。あとは、魚肉ソーセージ。おkだね[p]
#おまえ
（最後のは、いつもどおり関係ない）[p]
;→ 次の場面へ
@jump target="*c1_end"

*c1_end

;――朝会：引き継ぎと、今日のチケット――
[eval exp="f.hud_time = '9:00'; f.hud_place = '朝会'"]
[call storage="system/hud.ks"]
#リーダー
朝会ね。引き継ぎは「アラートなし」。今日のお仕事は2件[p]
今日は、バックアップを、見直そう[p]
[eval exp="f.tk_total = 2"]
;=========================================
; 【業務前半】（問題5問）バックアップの基礎
;=========================================
[eval exp="f.correct_am = 0"]
[eval exp="f.hud_time = '9:30'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：研修室。リーダーが、講師]
[bg storage="bg_training_room.gif" time="500"]

#リーダー
バックアップの種類から、勉強しよう[p]
全部のデータをコピーするのが、フルバックアップ[p]
前回から、変わった部分だけコピーするのが、増分バックアップだね[p]

[eval exp="f.tk_no = '#1123'; f.tk_from = 'リーダー'; f.tk_title = 'バックアップの仕組みを、見直す'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：増分バックアップ――
#リーダー
毎回、全部コピーしてたら、時間がかかりすぎるよね[p]
だから、前回から変わったところだけをコピーする方法があるんだ[p]
[eval exp="f.terms['増分バックアップ'] = '前回のバックアップから変わった部分だけをコピーする方式。時間と容量を節約できる'; f.toast = '用語図鑑に「増分バックアップ」を記録した'"]
[call storage="system/toast.ks"]

;Q1 増分バックアップ／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q1】[r]
前回のバックアップ以降に、変更された部分だけを、コピーするバックアップ方式は？
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="フルバックアップ"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="増分バックアップ"  target="*Q1_ok"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="ミラーリング"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="324"  text="暗号化"  target="*Q1_ng"  ]
[s]

*Q1_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#リーダー
効率がいいんだ。ただし、復元が、少し手間だね[p]
#
【解説】増分バックアップは、前回からの、変更分だけ。時間と容量を、節約できるが、復元には、前の分も、必要。[p]
@jump target="*Q1_end"

*Q1_ng
[cm]
[eval exp="f.wrong_today.push('増分バックアップ')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
前回からの、増えた分だけ。それが、増分だよ[p]
#
【解説】増分バックアップは、前回からの、変更分だけ。時間と容量を、節約できるが、復元には、前の分も、必要。[p]
@jump target="*Q1_end"

*Q1_end
;[場面：同期が、手を挙げる]

#同期
あのォ……質問っす[p]
#リーダー
どうぞ[p]
#同期
バックアップの、バックアップって、必要なんすか[p]
#リーダー
おやおや、いい質問だね[p]
#先輩
バックアップの、バックアップ！ ゴールキーパーが二人、ということか！[p]
;（ツッコミ）
#おまえ
先輩、そこまで、言ってません[p]
#リーダー
実は、必要なこともあるんだ。同じ場所に置いておくと、災害で、両方なくなるからね[p]

;――学ぶ：バックアップの保管場所――
#先輩
予備のボールを、同じカゴに入れてたらどうなる？ カゴごと流されたら、全部なくなるぜ！[p]
[eval exp="f.terms['バックアップの保管場所'] = 'バックアップは、元のデータと離れた場所に置く。同じ場所だと、火事や災害で両方なくなる'; f.toast = '用語図鑑に「バックアップの保管場所」を記録した'"]
[call storage="system/toast.ks"]

;Q2 バックアップの保管場所／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q2】[r]
バックアップデータは、どこに、保管するのが、望ましい？
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="元のデータと、離れた場所"  target="*Q2_ok"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="社長の机の、引き出し"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="元のデータと、同じ場所"  target="*Q2_ng"  ]
[s]

*Q2_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#リーダー
離れた場所に置くのが、基本だね[p]
#
【解説】同じ場所に、置くと、火災や災害で、元のデータも、バックアップも、一緒に失う。離れた場所に、保管する。[p]
@jump target="*Q2_end"

*Q2_ng
[cm]
[eval exp="f.wrong_today.push('バックアップの保管場所')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
同じ場所だと、一緒に失われるよ[p]
#
【解説】同じ場所に、置くと、火災や災害で、元のデータも、バックアップも、一緒に失う。離れた場所に、保管する。[p]
@jump target="*Q2_end"

*Q2_end

;――学ぶ：復元テスト――
#リーダー
いざというときの備えが、一番大事よ。……バックアップは、取って終わりじゃないんだ[p]
本当に戻せるか、実際に試してみるまでが、バックアップだよ[p]
[eval exp="f.terms['復元テスト'] = 'バックアップから、本当に元に戻せるかを、実際に試して確かめること'; f.toast = '用語図鑑に「復元テスト」を記録した'"]
[call storage="system/toast.ks"]

;Q3 復元テスト／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;※のちの、AIの提案（復元テストは不要）への、伏線
#
【Q3】[r]
バックアップを、取ったあと、本当に、元に戻せるかを、確認することは？
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="必要ない。取れていれば、十分"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="社長が、確認する"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="必要。実際に、復元できるか、定期的に、テストする"  target="*Q3_ok"  ]
[s]

*Q3_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#リーダー
その通り。ここが、一番大事なんだ[p]
#
【解説】バックアップは、取るだけでなく、復元できることを、確認して、はじめて、意味がある。[p]
@jump target="*Q3_end"

*Q3_ng
[cm]
[eval exp="f.wrong_today.push('復元テスト')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
戻せないバックアップは、バックアップとは、言えないよ[p]
#
【解説】バックアップは、取るだけでなく、復元できることを、確認して、はじめて、意味がある。[p]
@jump target="*Q3_end"

*Q3_end
#リーダー
試しに、新しい設定で、バックアップを流してみよう[p]
;タスク：バックアップの処理を、見守る（失敗したら、やり直す）
[eval exp="f.task_type = 'update'; f.task_who = 'leader'"]
[call storage="system/task.ks"]
[call storage="system/ticket.ks" target="*close"]
;[場面：業務前半の終わり]

#リーダー
前半は、ここまでだね。お昼にしよう[p]
新人さん。さっきの約束。昼休みに、話すね[p]
#おまえ
はい[p]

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
バックアップも、バッチリだぜ！[p]

[elsif exp="f.correct_am >= 2"]
;◆2問正解のとき
#先輩
いい調子だぜ！ 後半も、頑張れ！[p]

[else]
;◆1問以下のとき
#先輩
ドンマイだ！ 種類が多いからな！ 後半に、整理しよう！[p]
[endif]

;[場面：リーダーが、静かに、話し始める]

#リーダー
新人さん。聞いてくれるかい？[p]
#おまえ
はい[p]
#リーダー
俺さ、前の会社で、大変な失敗をしたんだ[p]
#おまえ
えっ[p]
#リーダー
お客様のデータを、全部、失ったんだよ[p]
#おまえ
全部……！？[p]
#リーダー
バックアップは、取ってた。でも、復元しようとしたら[p]
壊れていて、戻せなかったんだ[p]
#おまえ
…………[p]
#リーダー
お客様の信頼も、仕事も、一緒に失った[p]
だから、バックアップだけは、絶対に手を抜かないって、決めたんだよ[p]
#おまえ
……そうだったんですね[p]
#リーダー
sry。急に、重い話をして[p]
#おまえ
いえ。話してくれて、ありがとうございます[p]

;[選択肢：2回目（リーダーへの返事・信頼度）]
;選択肢1：リーダーの信頼度＋2
;選択肢2：リーダーの信頼度＋1
;選択肢3：リーダーの信頼度＋1
;※どれを選んでも、リーダーの信頼度は、上がる。反応が、変わる（変数を入れる段階で追加する）
#
リーダーに、何と、声をかける？
;選択肢のボタンの間かくがそろっていなかったので、横に広げて1行にし、縦の間かくを75にそろえた
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="24"  x="60"  width="1040"  y="120"  text="「話してくれて、ありがとうございます。僕も、バックアップを、大事にします」"  target="*c2_1"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="24"  x="60"  width="1040"  y="195"  text="「リーダーでも、失敗することが、あるんですね」"  target="*c2_2"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="24"  x="60"  width="1040"  y="270"  text="黙って、うなずく"  target="*c2_3"  ]
[s]

*c2_1
[cm]
[eval exp="f.t_leader += 2"]
;◆1を選んだ場合
#リーダー
……ありがとう。君は、いい後輩だね[p]
その気持ちが、備えの第一歩だよ[p]

@jump target="*c2_end"

*c2_2
[cm]
[eval exp="f.t_leader += 1"]
;◆2を選んだ場合
#リーダー
うん、あるよ。俺も、人間だからね[p]
だから、失敗から学ぶのが、大事なんだ[p]

@jump target="*c2_end"

*c2_3
[cm]
[eval exp="f.t_leader += 1"]
;◆3を選んだ場合
#リーダー
……聞いてくれて、ありがとう[p]
それだけで、十分だよ[p]
;→ 次の場面へ
@jump target="*c2_end"

*c2_end

;[場面：社長が、通りがかる]

#社長
ふっ……何を、しんみりしている[p]
#リーダー
社長。何でもないっすよ[p]
#社長
いいか、よく聞け……バックアップの費用の話だが[p]
#おまえ
費用、ですか[p]
#社長
ストレージの追加費用が、予算を超えてるぜ……[p]
#リーダー
ですが、大事な備えです[p]
#社長
……わかっている[p]
リーダーの、過去の失敗は、知っている[p]
#リーダー
社長……[p]
#社長
備えの費用は、削らない。……ただし、無駄遣いはするなよ[p]
#リーダー
おk。承知しました[p]
#おまえ
（社長も、リーダーの、事情を、知っていたんだ）[p]
;※社長が、陰で、社員の事情を、理解している描写
#同期
コーヒーも、バックアップしといてくれ！ ……いや、2杯入れてくれってこと！[p]
;タスク：同期のために、コーヒーを入れる
[eval exp="f.task_type = 'coffee'; f.task_who = 'douki'"]
[call storage="system/task.ks"]

;=========================================
; 【業務後半】（問題5問）暗号化、個人情報保護、復元テスト
;=========================================
[eval exp="f.hud_time = '13:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：午後・社内のサーバ室]
[bg storage="bg_server_room.gif" time="500"]

#リーダー
後半は、バックアップの中身を守る話だよ[p]
暗号化と、個人情報の扱いだね[p]
[eval exp="f.tk_no = '#1124'; f.tk_from = '営業部'; f.tk_title = 'お客さまの個人情報を、安全にバックアップしたい'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：tar――
#リーダー
お客さまのデータは、小さなファイルが、何千個もあるんだ。ばらばらのままだと、運ぶのも、鍵をかけるのも、大変だよね[p]
だから、まず「tar」で、1つのファイルに、まとめるんだ。引っ越しで、荷物を段ボール箱に、詰めるようなものだね[p]
[eval exp="f.terms['tar'] = 'たくさんのファイルやフォルダを、1つのファイルにまとめたり、元に戻したりするLinuxのコマンド。バックアップでよく使う'; f.toast = '用語図鑑に「tar」を記録した'"]
[call storage="system/toast.ks"]

;Q4 tar／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q4】[r]
たくさんのファイルを、バックアップのために、1つのファイルに、まとめるコマンドは？
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="pwd"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="cd"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="rm"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="324"  text="tar"  target="*Q4_ok"  ]
[s]

*Q4_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#リーダー
そう。段ボールに詰めるのが、tar だよ[p]
#
【解説】tar は、たくさんのファイルやフォルダを、1つのファイル（アーカイブ）にまとめたり、元に戻したりする。バックアップや、データを運ぶときに、よく使う。[p]
@jump target="*Q4_end"

*Q4_ng
[cm]
[eval exp="f.wrong_today.push('tar')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
箱に詰めるのは、tar だよ[p]
#
【解説】tar は、たくさんのファイルやフォルダを、1つのファイル（アーカイブ）にまとめたり、元に戻したりする。バックアップや、データを運ぶときに、よく使う。[p]
@jump target="*Q4_end"

*Q4_end
#リーダー
箱に詰めたら、次は、鍵をかける番だね[p]

;――学ぶ：公開鍵暗号方式――
#リーダー
暗号には、鍵が2本ある方式があるんだ。カギをかける用の「公開鍵」と、開ける用の「秘密鍵」[p]
かける鍵は、みんなに配ってもいい。開ける鍵だけ、自分で大事に持っておくんだよ[p]
[eval exp="f.terms['公開鍵暗号方式'] = '暗号にする鍵（公開鍵）と、元に戻す鍵（秘密鍵）が別々の暗号の方式'; f.toast = '用語図鑑に「公開鍵暗号方式」を記録した'"]
[call storage="system/toast.ks"]

;Q5 暗号化／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q5】[r]
暗号化に関する記述のうち、適切なものはどれか。
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="暗号文を平文に戻すことをリセットという。"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="共通鍵暗号方式では、暗号文と共通鍵を同時に送信する。"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="公開鍵暗号方式では、暗号化のための鍵と平文に戻すための鍵が異なる。"  target="*Q5_ok"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="324"  text="電子署名には、共通鍵暗号方式が使われる。"  target="*Q5_ng"  ]
[s]

*Q5_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#リーダー
公開鍵と秘密鍵は、別の鍵。バックアップを守るときにも、役に立つよ[p]
#
【解説】公開鍵暗号方式は、暗号化の鍵（公開鍵）と、元に戻す鍵（秘密鍵）が別。暗号文を元に戻すのは「復号」。共通鍵は同じ鍵を使うので、暗号文と一緒に送ってはいけない。[p]
@jump target="*Q5_end"

*Q5_ng
[cm]
[eval exp="f.wrong_today.push('公開鍵暗号方式')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
暗号化と復号で、鍵が別なのが、公開鍵暗号方式だよ[p]
#
【解説】公開鍵暗号方式は、暗号化の鍵（公開鍵）と、元に戻す鍵（秘密鍵）が別。暗号文を元に戻すのは「復号」。共通鍵は同じ鍵を使うので、暗号文と一緒に送ってはいけない。[p]
@jump target="*Q5_end"

*Q5_end

;――学ぶ：個人情報の保管――
#営業
……客の個人情報。……バックアップでも、扱いは同じだ[p]
[eval exp="f.terms['個人情報の保管'] = '個人情報をバックアップするときは、さわれる人を限って、暗号化して保管する'; f.toast = '用語図鑑に「個人情報の保管」を記録した'"]
[call storage="system/toast.ks"]

;Q6 個人情報保護／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q6】[r]
顧客の個人情報を、バックアップするとき、適切な、扱いは？
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="誰でも、見られる場所に、保管する"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="アクセス権限を、制限して、暗号化したうえで、保管する"  target="*Q6_ok"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="社外の、個人のパソコンに、コピーする"  target="*Q6_ng"  ]
[s]

*Q6_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#リーダー
個人情報の扱いには、慎重に、だね[p]
#
【解説】個人情報は、法律で、厳しく、保護されている。権限の制限と、暗号化で、漏えいを防ぐ。[p]
@jump target="*Q6_end"

*Q6_ng
[cm]
[eval exp="f.wrong_today.push('個人情報の保管')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
個人情報のバックアップこそ、厳重に守るんだよ[p]
#
【解説】個人情報は、法律で、厳しく、保護されている。権限の制限と、暗号化で、漏えいを防ぐ。[p]
@jump target="*Q6_end"

*Q6_end
#営業
……印刷した名簿は、もういらない。……処分しておけ[p]
;タスク：個人情報の書類をシュレッダーへ、ほかは棚へ
[eval exp="f.task_type = 'shredder'; f.task_who = 'eigyo'"]
[call storage="system/task.ks"]
;[場面：パソコンの画面に、AIが、現れる]

#AI
こんにちは！ バックアップについて、お手伝い、します！[p]
バックアップは、とても簡単です！ 毎日、取るだけで、100%、安心です！[p]
復元テストは、時間の無駄なので、不要です！[p]
暗号鍵は、バックアップと、同じ場所に、保管すれば、便利です！[p]
#リーダー
…………[p]
#おまえ
…………[p]
#先輩
おいおい、AI。それは、オウンゴールだぜ[p]
#同期
全部、危ねェことを言ってるぞ[p]
;[場面：AIが、静かに、謝る]

#AI
……失礼しました。バックアップについては、私の理解が、浅かったようです[p]
#おまえ
素直に、謝るようになったな[p]
#AI
あなたから、学ばせて、いただきました[p]
#おまえ
お互い、様だよ[p]
#先輩
AIも、成長してるぜ！[p]

;――学ぶ：リストア――
#先輩
バックアップから元に戻すことを、何て言うか知ってるか？ 復元、英語で言うと……[p]
[eval exp="f.terms['リストア'] = 'バックアップから、データを元の状態に戻す作業'; f.toast = '用語図鑑に「リストア」を記録した'"]
[call storage="system/toast.ks"]

;Q7 復元の手順／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q7】[r]
バックアップから、データを、元の状態に戻す作業を、何という？
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="リストア（復元）"  target="*Q7_ok"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="バックアップ"  target="*Q7_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="アップデート"  target="*Q7_ng"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="22"  x="60"  width="1040"  y="324"  text="ダウンロード"  target="*Q7_ng"  ]
[s]

*Q7_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#リーダー
バックアップは、リストアして、はじめて完成なんだ[p]
#
【解説】リストアは、バックアップから、データを、元に戻すこと。定期的に、リストアのテストを、行うことが、大切。[p]
@jump target="*Q7_end"

*Q7_ng
[cm]
[eval exp="f.wrong_today.push('リストア')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
戻す作業は、リストアだよ。覚えておいてね[p]
#
【解説】リストアは、バックアップから、データを、元に戻すこと。定期的に、リストアのテストを、行うことが、大切。[p]
@jump target="*Q7_end"

*Q7_end
[call storage="system/ticket.ks" target="*close"]

;[場面：実践・バックアップの、復元テスト]

#リーダー
じゃあ、実際にやってみよう[p]
新人さん。昨日のテスト環境のバックアップを、リストアしてみて[p]
#おまえ
はい[p]
;[効果音：キーボードを叩く音]
[playse storage="se_keyboard.mp3" buf="2"]
……リストア、開始[p]
[stopse buf="2"]
;[効果音：進捗バーが、進む]
[playse storage="se_piko.mp3"]
……完了しました。データが、戻りました[p]
#リーダー
成功だね。……これが、安心感、ってやつだよ[p]
#おまえ
はい。何か、ほっとします[p]
#リーダー
備えがあると、人は、慌てずにいられるんだ[p]
いざというときの備えが、一番大事だよ[p]
#おまえ
……はい[p]
;※リーダーの決めゼリフ。冬（第6章）の大規模障害への、伏線

;=========================================
; 【日報】今日やったことをまとめて、提出する
;=========================================
[eval exp="f.hud_time = '17:30'; f.hud_place = '日報'"]
[call storage="system/hud.ks"]
[call storage="system/nippo.ks"]
[if exp="f.day_rate >= 0.8"]
#リーダー
これで、いざというときも、安心だね。……いざというときが、来ないといいけど[p]
[elsif exp="f.day_rate >= 0.5"]
#先輩
バックアップは、ゴールキーパーの控えだ！ 大事にしろよ！[p]
[else]
#リーダー
バックアップの方式は、いくつもあってややこしいよね。机で見直しておこう[p]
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
3日目の仕事が、終わった。[p]
備えの、大切さを、学んだ一日だった。[p]

;[選択肢：終業後（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：同期の信頼度＋1
;選択肢3：リーダーの信頼度＋1
;選択肢4：営業の信頼度＋1
#
今日の夕方、誰と過ごす？
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="24"  x="290"  width="700"  y="120"  text="先輩と、リストアの、手順を、もう一度、練習する"  target="*c3_1"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="24"  x="290"  width="700"  y="195"  text="同期と、今日の用語を、整理する"  target="*c3_2"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="24"  x="290"  width="700"  y="270"  text="リーダーに、過去の話の、続きを、聞く"  target="*c3_3"  ]
[glink  color="black"  storage="ch4_6/scene5_3.ks"  size="24"  x="290"  width="700"  y="345"  text="営業に、お客様向けの、バックアップの、説明を、相談する"  target="*c3_4"  ]
[s]

*c3_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
リストアは、失敗が許されない作業だぜ！ PKと同じだ！[p]
何回やっても、練習は裏切らないぜ！[p]
#おまえ
何回、やらせる、つもりですか[p]
#先輩
納得するまで、だぜ！[p]

@jump target="*c3_end"

*c3_2
[cm]
[eval exp="f.t_douki += 1"]
;◆2を選んだ場合
#同期
フル、増分、リストア、暗号化。覚える用語が、多いぜ[p]
#おまえ
でも、全部、データを、守るための、用語だよ[p]
#同期
オデも、プリンタのデータを、守るぜ[p]
#おまえ
プリンタのデータ、あるの？[p]
#同期
……ねェ、かも[p]

@jump target="*c3_end"

*c3_3
[cm]
[eval exp="f.t_leader += 1"]
;◆3を選んだ場合
#リーダー
あのとき、お客様に言われたんだ[p]
『あなたを、信頼していたのに』って[p]
それが、今も、忘れられないんだよ[p]
#おまえ
リーダー……[p]
#リーダー
だから、今は、君たちを守るための備えを、整えてるんだ[p]
#おまえ
（リーダーの、強さの、理由が、わかった気がする）[p]

@jump target="*c3_end"

*c3_4
[cm]
[eval exp="f.t_eigyo += 1"]
;◆4を選んだ場合
#営業
……客向けの説明は、数字が大事[p]
……『何日分のデータが戻せるか』。必ず、書け[p]
#おまえ
はい[p]
#営業
……安心は、数字にできる。……覚えておけ[p]
@jump target="*c3_end"

*c3_end

;=========================================
; 【自宅】（リザルト）
;=========================================
[call storage="system/home.ks"]

;次のファイルへ
@jump storage="ch4_6/scene5_4.ks"
