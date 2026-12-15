;=========================================
; 第3章 1日目（7月6日）
; 「仕事の1日」の形：朝会 → チケット #0706（SLA）・#0707（議事録）→ 昼休み → #0708（稼働率・お詫び）→ 日報 → 終業後 → お金のイベント → 自宅
; この日の問題：SLA・インシデント管理・AIの答えの確認・稼働率・AIの答えの確認・問題管理
;   右上に「今の状況」（system/hud.ks）、チケットは system/ticket.ks、タスクは system/task.ks、日報は system/nippo.ks
;=========================================

*start
[cm]
[clearfix]
[start_keyconfig]
;章セレクトで、この章を選べるようにする
[eval exp="sf.reach_ch3 = true"]

;章の始まり：章ごとの判定のために、問題の数を数え直す
[eval exp="f.term_q = 0; f.term_ok = 0"]
[eval exp="f.tr_chapter = '第3章'; f.tr_title = 'バカ野郎は、一度だけ'; f.tr_date = '7月6日'; f.tr_skip = '～ 1か月後 ～'"]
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
第2章が終わって、1か月が過ぎた。[p]
7月。外は、うるさいほどの、セミの声だ。[p]

;[bg storage="（オフィス（朝））" time="500"]
;[場面：会社の前（夏）]
[bg storage="bg_company_front_summer.gif" time="500"]

第3章 1日目。試用期間が終わって、すっかり、会社に慣れた。[p]
#同期
暑ィな……自動ドアも、今日は重そうだぜ[p]
#おまえ
ドアが、重いのは、ありえない[p]
#同期
あ、挟まった。ウオォォォッ！[p]
;（ツッコミ）
#おまえ
やっぱり、挟まった[p]
;※自動ドアに挟まれるお約束。1か月ぶり

;[場面：パソコンの前。主人公が、AIに話しかけている]
[bg storage="bg_team_desk.gif" time="500"]

AI、今日の議事録、まとめて[p]
#AI
お任せください！ 完璧に、まとめます！ 100%、正確です！[p]
#おまえ
ありがとう。助かる[p]
#同期
なあ、最近、AIに頼りっぱなしじゃねェか？[p]
#おまえ
だって、便利なんだよ。メール、議事録、報告書、全部、やってくれる[p]
#同期
便利なのは、わかるけどよ……[p]
#おまえ
大丈夫。AIは、100%って言ってるから[p]
#同期
それ、AIが自分で言ってるだけだよな[p]
#おまえ
（確かに）[p]

;[場面：先輩が登場]

#先輩
おう、新人！ AIを使いこなしてるか！[p]
#おまえ
はい。すごく、便利です[p]
#先輩
いいぞ！ ただし、使うだけじゃなくて、確かめる力も育てるんだぜ！[p]
;（……たぶん）
#おまえ
はい。確認も、しています[p]
#先輩
ならいい！ 今日は、サービス管理の勉強だぜ！[p]

;[選択肢：1回目（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：同期の信頼度＋1
;選択肢3：リーダーの信頼度＋1
;※どれを選んでも、次の場面につながる
#
朝のあいさつ。まず、誰と話す？
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="24"  x="290"  width="700"  y="120"  text="先輩に、AIの上手な使い方を、聞く"  target="*c1_1"  ]
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="24"  x="290"  width="700"  y="195"  text="同期に、「AI、便利だよ」と、すすめる"  target="*c1_2"  ]
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="24"  x="290"  width="700"  y="270"  text="リーダーに、最近のAIの使い方を、相談する"  target="*c1_3"  ]
[s]

*c1_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
AIは、パスの出し手だ！ シュートを打つのは、お前だぜ！[p]
#おまえ
（それは、ちょっと名言かもしれない）[p]
@jump target="*c1_end"

*c1_2
[cm]
[eval exp="f.t_douki += 1"]
;◆2を選んだ場合
#同期
便利なのは、わかるぜ。でもオデは、まだ、AIのボタンの場所もわかんねェ[p]
#おまえ
（そこからか）[p]
@jump target="*c1_end"

*c1_3
[cm]
[eval exp="f.t_leader += 1"]
;◆3を選んだ場合
#リーダー
使い方かい？ 便利な分だけ、確認を一回足す。それでおkだね[p]
#おまえ
（一回足す、か）[p]
;→ 次の場面へ
@jump target="*c1_end"

*c1_end

;――朝会：引き継ぎと、今日のチケット――
[eval exp="f.hud_time = '9:00'; f.hud_place = '朝会'"]
[call storage="system/hud.ks"]
#リーダー
朝会ね。引き継ぎは「アラートなし」。平和な夏の朝だね[p]
今日のお仕事は3件。AIも使って、手早くいこうか[p]
[eval exp="f.tk_total = 3"]
;=========================================
; 【業務前半】（問題5問）ITサービスマネジメント
;=========================================
[eval exp="f.correct_am = 0"]
[eval exp="f.hud_time = '9:30'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：会議室]
[bg storage="bg_meeting_room.gif" time="500"]

#先輩
今日のテーマは、サービス管理だぜ！ IT部門は、サービスを届けるチームだ！[p]
お客様に、サービスを、安定して届け続ける。90分間、ずっとボールをキープするのと同じだぜ！[p]

[eval exp="f.tk_no = '#0706'; f.tk_from = '営業部'; f.tk_title = 'お客さまとのSLAを、見直したい'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：SLA――
#リーダー
お客さまとは「どんなサービスを、どのくらいの品質で届けるか」を、先に約束しておくんだ[p]
「1年のうち99.9%は動かします」みたいにね。その約束を「SLA」っていうよ[p]
[eval exp="f.terms['SLA'] = 'サービスを提供する側と使う側で、「どこまで・どのくらいの品質で」提供するかを、先に決めておく約束'; f.toast = '用語図鑑に「SLA」を記録した'"]
[call storage="system/toast.ks"]

;Q1 SLA／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q1】[r]
ITサービスの提供者と顧客の間でサービスレベルに関して取り交わすSLAの目的はどれか。
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="サービスの範囲と品質を明確にする。"  target="*Q1_ok"  ]
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="サービスマネジメントを定期的にチェックする手順を明確にする。"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="システム化目標を明確にする。"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="22"  x="60"  width="1040"  y="324"  text="要員に必要な教育を明確にする。"  target="*Q1_ng"  ]
[s]

*Q1_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
お客様との約束だな！ これを破ると、大変だぜ！[p]
#
【解説】SLAは、サービスの範囲と品質（たとえば稼働率99.9%以上など）を、提供者と利用者の間で、あらかじめ決めておく約束。[p]
@jump target="*Q1_end"

*Q1_ng
[cm]
[eval exp="f.wrong_today.push('SLA')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
SLA は、サービスの約束事だぜ！[p]
#
【解説】SLAは、サービスの範囲と品質（たとえば稼働率99.9%以上など）を、提供者と利用者の間で、あらかじめ決めておく約束。[p]
@jump target="*Q1_end"

*Q1_end

;――学ぶ：インシデント管理――
#先輩
試合中にケガ人が出たら、まず手当てだ！ 原因を調べるのは、試合のあとだぜ！[p]
#リーダー
障害のときも、まずはサービスを元に戻すのが先。これを「インシデント管理」っていうよ[p]
[eval exp="f.terms['インシデント管理'] = '障害が起きたとき、原因さがしより先に、まずサービスを元どおり使えるようにする活動'; f.toast = '用語図鑑に「インシデント管理」を記録した'"]
[call storage="system/toast.ks"]

;Q2 インシデント管理／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q2】[r]
インシデント管理に関する記述のうち、適切なものはどれか。
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="SLAで定められた時間内で解決できないインシデントは、問題管理へ引き継ぐ。"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="インシデントの再発防止のための対策を実施する。"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="インシデントの原因追究よりも正常なサービス運用の回復を優先させる。"  target="*Q2_ok"  ]
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="22"  x="60"  width="1040"  y="324"  text="解決方法が分かっているインシデントの発生は記録する必要はない。"  target="*Q2_ng"  ]
[s]

*Q2_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
インシデントが起きたら、まず、サービスを復旧するんだぜ！[p]
#
【解説】インシデント管理は、サービスの回復を、原因探しより先に行う。再発防止や根本原因の追究は、問題管理の仕事。[p]
@jump target="*Q2_end"

*Q2_ng
[cm]
[eval exp="f.wrong_today.push('インシデント管理')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
インシデントは、原因探しより、まず復旧だ！ 再発防止は、問題管理の仕事だぜ！[p]
#
【解説】インシデント管理は、サービスの回復を、原因探しより先に行う。再発防止や根本原因の追究は、問題管理の仕事。[p]
@jump target="*Q2_end"

*Q2_end
#先輩
SLAの説明資料、営業に渡したぜ！ ……ってことで、次だ！[p]
[call storage="system/ticket.ks" target="*close"]
[eval exp="f.tk_no = '#0707'; f.tk_from = '総務部'; f.tk_title = '会議の議事録を、AIでまとめて'"]
[call storage="system/ticket.ks" target="*in"]
;[場面転換：主人公が、AIに、議事録を頼んでいる]

#おまえ
AI、さっきの会議の議事録を、まとめて[p]
#AI
お任せください！ まとめました！ 決定事項は、『来週の月曜日に、システムを、停止する』です！[p]
#同期
えっ、システム停止なんて、決まってたっけ？[p]
#先輩
俺も、聞いてないぜ！[p]
#おまえ
あ……確かに、月曜日の話は、してたけど、決まってはいなかった[p]
#先輩
確認しろ！ 議事録は、会議の公式記録だぜ！[p]
[eval exp="f.terms['AIの答えの確認'] = 'AIは、自信満々にまちがえることがある。使う前に、人が正しいか確かめる'; f.toast = '用語図鑑に「AIの答えの確認」を記録した'"]
[call storage="system/toast.ks"]

;Q3 AI提案の見極め（議事録）／2択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;選択肢1（f.ai_ok＋1）
;※不正解でも、先輩と同期が止めてくれる。被害は出ない（笑いで終わる）
#
【Q3】[r]
AIがまとめた議事録を、どう扱う？
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="会議の内容と、照らし合わせて、確認してから共有する"  target="*Q3_ok"  ]
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="そのまま、全員に共有する"  target="*Q3_ng"  ]
[s]

*Q3_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1; f.ai_ok += 1"]
#
【正解！】[l][r]
#先輩
いいぞ！ 議事録は、確認してから出す！[p]
@jump target="*Q3_end"

*Q3_ng
[cm]
[eval exp="f.wrong_today.push('AIの答えの確認')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
危なかったぜ！ 『決まってないこと』を、決まったことにするところだった！[p]
@jump target="*Q3_end"

*Q3_end
#リーダー
まとめた議事録は、クラウドの正しいフォルダに入れておいてね[p]
;タスク：議事録や資料を、クラウドの正しいフォルダへ
[eval exp="f.task_type = 'cloud'; f.task_who = 'leader'"]
[call storage="system/task.ks"]
[call storage="system/ticket.ks" target="*close"]

;[場面：業務前半の終わり]

#先輩
前半は、ここまで！ ハーフタイムだぜ！[p]
#おまえ
ありがとうございます[p]
#同期
さっきの議事録、危なかったな[p]
#おまえ
うん。AIも、間違えることが、あるんだな[p]
#同期
だから、確認が大事なんだよな[p]

;=========================================
; 【昼休み】（先輩の評価）
;=========================================
[eval exp="f.hud_time = '12:00'; f.hud_place = '昼休み'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_easygoing.mp3" restart="false"]

;[場面：休憩スペース（夏）]
[bg storage="bg_break_space_summer.gif" time="500"]

#先輩
前半の成績、見せてみろ！[p]

;▼分岐（午前の正解数 f.correct_am で切り替え）
[if exp="f.correct_am >= 3"]
;◆3問とも正解のとき
#先輩
サービス管理の基本が、しっかり入ってるな！[p]

[elsif exp="f.correct_am >= 2"]
;◆2問正解のとき
#先輩
いい調子だぜ！ 後半も、頑張れ！[p]

[else]
;◆1問以下のとき
#先輩
ドンマイだぜ！ 用語が似てて、ややこしいからな！ 後半に、整理しよう！[p]
[endif]

;[場面：営業が、近づいてくる]

#営業
……そこの。AI、使ってるらしいな[p]
#おまえ
はい。便利です[p]
#営業
……便利なのは、わかる。……使いすぎるな[p]
#おまえ
え、はい[p]
#営業
……考えるのが、仕事。AIは、補助[p]
#おまえ
……はい[p]
#営業
……頼りすぎると、頭がさびる[p]
#おまえ
（耳が痛い）[p]

;[場面：社長が、通りがかる]

#社長
ふっ……AIを、使ってるそうだな[p]
#おまえ
はい[p]
#社長
いいか、よく聞け……AIは、ライセンス料が高いんだぜ……[p]
#おまえ
無駄には、使っていません[p]
;（立ち去る。なぜか、スキップで）
#社長
……ふっ[p]
#同期
社長、AIの費用が気になってんだな[p]
;（ツッコミ）
#おまえ
そこなんだ[p]
#同期
暑いから、アイスコーヒーにしてくれ！ ……ボタンは、同じだよな？[p]
;タスク：同期のために、コーヒーを入れる
[eval exp="f.task_type = 'coffee'; f.task_who = 'douki'"]
[call storage="system/task.ks"]

;=========================================
; 【業務後半】（問題5問）サービス管理の続き
;=========================================
[eval exp="f.hud_time = '13:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：午後・席に戻る]
[bg storage="bg_team_desk.gif" time="500"]

#先輩
後半は、インシデントが起きたときの、対応の話だぜ！[p]
障害は、必ず起きる。大事なのは、起きたときの動き方だ！ 失点したあとの、立て直しだぜ！[p]

[eval exp="f.tk_no = '#0708'; f.tk_from = '営業部'; f.tk_title = '稼働率の説明と、お客さまへのお詫びメール'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：稼働率――
#リーダー
稼働率は「どれくらいの割合で動いているか」。0.9なら、90%の時間は動いてるってことだね[p]
#先輩
装置を一列につなぐ「直列」は、全員がそろわないと動けない！ だから、稼働率を掛け算するんだぜ！[p]
[eval exp="f.terms['稼働率'] = 'システムが、動いている時間の割合。装置を直列につなぐと、稼働率は掛け算になって下がる'; f.toast = '用語図鑑に「稼働率」を記録した'"]
[call storage="system/toast.ks"]

;Q4 稼働率（直列）／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
[font size="25"]
#
【Q4】[r]
稼働率0.9の装置を2台直列に接続したシステムに、同じ装置をもう1台追加して3台直列のシステムにしたとき、システム全体の稼働率は2台直列のときを基準にすると、どのようになるか。
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="10%上がる。"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="変わらない。"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="10%下がる。"  target="*Q4_ok"  ]
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="22"  x="60"  width="1040"  y="324"  text="30%下がる。"  target="*Q4_ng"  ]
[s]

*Q4_ok
[cm]
[resetfont]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#先輩
計算も、バッチリだな！[p]
#
【解説】直列の稼働率は、掛け算で求める。2台は0.9×0.9＝0.81、3台は0.9×0.9×0.9＝0.729。0.729÷0.81＝0.9なので、10%下がる。[p]
@jump target="*Q4_end"

*Q4_ng
[cm]
[eval exp="f.wrong_today.push('稼働率')"]
[resetfont]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
直列は、稼働率を掛け算する！ 台数が増えるほど、下がるんだぜ！[p]
#
【解説】直列の稼働率は、掛け算で求める。2台は0.9×0.9＝0.81、3台は0.9×0.9×0.9＝0.729。0.729÷0.81＝0.9なので、10%下がる。[p]
@jump target="*Q4_end"

*Q4_end
;[場面転換：主人公が、AIに、メールの下書きを頼む]

#おまえ
AI、お客様への、お詫びメールを、書いて[p]
#AI
お任せください！ 書きました！ 『このたびは、ご迷惑をおかけしました。原因は、すべて、お客様の操作ミスです』[p]
#同期
ちょっと待て！ それは、まずいだろ！[p]
#おまえ
あっ、本当だ。お客様のせいに、してる[p]
#先輩
お詫びで、お客様のせいにしたら、大炎上だぜ！[p]
[eval exp="f.terms['AIの答えの確認'] = 'AIは、自信満々にまちがえることがある。使う前に、人が正しいか確かめる'; f.toast = '用語図鑑に「AIの答えの確認」を記録した'"]
[call storage="system/toast.ks"]

;Q5 AI提案の見極め（お詫びメール）／2択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;選択肢1（f.ai_ok＋1）
;※不正解でも、同期と先輩が止める。被害は、出さない
#
【Q5】[r]
AIが書いた、お詫びメールを、どう扱う？
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="内容を読んで、直してから、送る"  target="*Q5_ok"  ]
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="そのまま、送る"  target="*Q5_ng"  ]
[s]

*Q5_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.ai_ok += 1"]
#
【正解！】[l][r]
#先輩
ナイス判断だぜ！ 送る前に、読む！ それが鉄則だ！[p]
@jump target="*Q5_end"

*Q5_ng
[cm]
[eval exp="f.wrong_today.push('AIの答えの確認')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
それは、止めたぜ！ 危うく、大炎上だ！[p]
@jump target="*Q5_end"

*Q5_end

;――学ぶ：問題管理――
#リーダー
インシデント管理で、とりあえず元に戻したあと。「なぜ起きたのか」を突き止めるのが「問題管理」だよ[p]
原因を直して、同じことが二度と起きないようにするんだ[p]
[eval exp="f.terms['問題管理'] = '障害の根本の原因を突き止めて、同じ障害が二度と起きないようにする活動'; f.toast = '用語図鑑に「問題管理」を記録した'"]
[call storage="system/toast.ks"]

;Q6 問題管理／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q6】[r]
ITサービスマネジメントにおける問題管理の事例はどれか。
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="障害再発防止に向けて、アプリケーションの不具合箇所を突き止めた。"  target="*Q6_ok"  ]
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="ネットワーク障害によって電子メールが送信できなかったので、電話で内容を伝えた。"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="プリンターのトナーが切れたので、トナーの交換を行った。"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="22"  x="60"  width="1040"  y="324"  text="利用者からの依頼を受けて、パスワードの初期化を行った。"  target="*Q6_ng"  ]
[s]

*Q6_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#先輩
原因を突き止めて、再発を防ぐ。いい考え方だぜ！[p]
#
【解説】問題管理は、障害の根本の原因を突き止めて、再発を防ぐ活動。目の前の障害をとりあえず収めるのは、インシデント管理。[p]
@jump target="*Q6_end"

*Q6_ng
[cm]
[eval exp="f.wrong_today.push('問題管理')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
根本原因を調べるのが、問題管理だぜ！[p]
#
【解説】問題管理は、障害の根本の原因を突き止めて、再発を防ぐ活動。目の前の障害をとりあえず収めるのは、インシデント管理。[p]
@jump target="*Q6_end"

*Q6_end
#リーダー
最後に、机の書類を片付けて、今日は上がろうか[p]
;タスク：個人情報の書類をシュレッダーへ、ほかは棚へ
[eval exp="f.task_type = 'shredder'; f.task_who = 'leader'"]
[call storage="system/task.ks"]
[call storage="system/ticket.ks" target="*close"]

;[場面：業務後半の終わり]

#先輩
試合終了だ！ AIの使い方も、勉強も、いい調子だな！[p]
#おまえ
はい。AIは、便利ですが、確認が、大事ですね[p]
#先輩
そうだ！ それを忘れるなよ！[p]
#リーダー
でも、ほんとに気をつけてね。便利さに慣れると、人は確認を忘れるから。……大事な話だから、ここで保存しとく？[p]
;（……忘れないようにしよう）
#おまえ
はい[p]
;※リーダーの、さりげない注意。明日の障害への、伏線

;=========================================
; 【日報】今日やったことをまとめて、提出する
;=========================================
[eval exp="f.hud_time = '17:30'; f.hud_place = '日報'"]
[call storage="system/hud.ks"]
[call storage="system/nippo.ks"]
[if exp="f.day_rate >= 0.8"]
#リーダー
AIもうまく使って、3件とも完了だね。……AIの答え、ちゃんと確かめた？[p]
[elsif exp="f.day_rate >= 0.5"]
#先輩
AIのおかげで、今日は楽勝だったな！ ……楽勝すぎて、ちょっとこわいぜ！[p]
[else]
#リーダー
サービス管理の言葉は、むずかしいね。机で、ゆっくり見直そう[p]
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
穏やかな一日が、終わった。夕日が、窓を染めている。[p]

;[選択肢：終業後（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：同期の信頼度＋1
;選択肢3：リーダーの信頼度＋1
;選択肢4：営業の信頼度＋1
#
今日の夕方、誰と過ごす？
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="24"  x="290"  width="700"  y="120"  text="先輩と、サービス管理の用語を、整理する"  target="*c2_1"  ]
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="24"  x="290"  width="700"  y="195"  text="同期と、AIの使い方について、話す"  target="*c2_2"  ]
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="24"  x="290"  width="700"  y="270"  text="リーダーに、AIとの距離感について、聞く"  target="*c2_3"  ]
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="24"  x="290"  width="700"  y="345"  text="営業に、AIを使った営業資料づくりの、コツを聞く"  target="*c2_4"  ]
[s]

*c2_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
SLA、インシデント、問題管理。覚える用語が、多いな！[p]
でも、全部、お客様のための仕組みだぜ！[p]
#おまえ
はい[p]

@jump target="*c2_end"

*c2_2
[cm]
[eval exp="f.t_douki += 1"]
;◆2を選んだ場合
#同期
AIって、便利だけど、ちょっと怖ェよな[p]
#おまえ
怖い、っていうと？[p]
#同期
自信満々に、間違えるところだよ[p]
#おまえ
確かに。『100%』って、自分で言うし[p]

@jump target="*c2_end"

*c2_3
[cm]
[eval exp="f.t_leader += 1"]
;◆3を選んだ場合
#リーダー
AIは、道具だよ。頼りすぎると、自分で判断する力が、弱くなるね[p]
ときどき、AIを使わずに、自分で考える時間も、作ってね。おkかな[p]
#おまえ
（その通りだ）[p]

@jump target="*c2_end"

*c2_4
[cm]
[eval exp="f.t_eigyo += 1"]
;◆4を選んだ場合
#営業
……営業資料。AIに、下書きを書かせる[p]
……ただし、数字と、固有名詞は、自分の目で確認[p]
#おまえ
どうしてですか[p]
#営業
……AIは、数字と名前を、間違えやすい[p]
#おまえ
（先輩たちの話と、つながってきた）[p]
@jump target="*c2_end"

*c2_end

;=========================================
; 【自宅】（リザルト）
;=========================================
;お金のイベント（第3章）：ワンクリック詐欺
[call storage="system/hud.ks" target="*hide"]
[bg storage="bg_home_night.gif" time="500"]
#
寝る前に、スマホで、おもしろ動画のサイトを見ていた。[p]
再生ボタンを押した、そのとき。[p]
#スマホ
【ご登録ありがとうございます】会員登録が完了しました。登録料 30,000円を、3日以内にお支払いください。お支払いがない場合、法的手続きに移ります。[p]
#おまえ
（えっ、登録……？ 押しただけなのに……法的手続き？）[p]
#
どうする？
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="24"  x="290"  width="700"  y="150"  text="こわいので、すぐに3万円を払う"  target="*scam_pay"  ]
[glink  color="black"  storage="ch1_3/scene3_1.ks"  size="24"  x="290"  width="700"  y="230"  text="払わないで、画面を閉じる"  target="*scam_close"  ]
[s]

*scam_pay
[cm]
#
書いてあった口座に、3万円を振り込んだ。[p]
数日後、同じサイトから「延滞料」の請求が、また届いた。[p]
[playse storage="se_wrong.mp3"]
[eval exp="f.money = Math.max(0, f.money - 30000); f.wrong_today.push('ワンクリック詐欺'); f.toast = '所持金が 30,000円 減った……'"]
[call storage="system/toast.ks"]
#おまえ
（……ボタンを1回押しただけで、契約なんて、成り立たないんだった）[p]
@jump target="*scam_end"

*scam_close
[cm]
#
画面を閉じた。……あとで調べると、同じ画面の話が、たくさん出てきた。[p]
#おまえ
（1回押しただけで、登録にはならない。あわてて払うのが、相手のねらいだ）[p]
[playse storage="se_correct.mp3"]
[eval exp="f.toast = 'ワンクリック詐欺を、見抜いた！'"]
[call storage="system/toast.ks"]

*scam_end
[eval exp="f.terms['ワンクリック詐欺'] = 'リンクやボタンを1回押しただけで「登録完了、料金を払え」とおどす手口。払う必要はなく、連絡もしない'"]
[call storage="system/home.ks"]

;次のファイルへ
@jump storage="ch1_3/scene3_2.ks"
