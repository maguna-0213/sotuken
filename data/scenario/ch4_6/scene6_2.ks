;=========================================
; 第6章 2日目（1月14日）
; 「仕事の1日」の形：大規模障害（チケット #0115）→ 差し入れ → 復旧作業とAIの見極め（★キー選択肢：管理者権限）→ 日報 → 徹夜の対応 → 仮眠室
; この日の問題：障害の初動・AIの答えの確認・影響範囲・AIの答えの確認・AIの答えの確認・AIの答えの確認・リストア
;   右上に「今の状況」（system/hud.ks）、チケットは system/ticket.ks、タスクは system/task.ks、日報は system/nippo.ks
;=========================================

*start
[cm]
[clearfix]
[start_keyconfig]

;日の始まりの演出
[eval exp="f.tr_date = '1月14日'; f.tr_skip = ''"]
[call storage="system/transition.ks" target="*day"]

;=========================================
; 【朝】
;=========================================
[eval exp="f.hud_time = '8:30'; f.hud_place = '障害発生'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_walk.mp3" restart="false"]

;[bg storage="（オフィス（朝））" time="500"]
[bg storage="bg_office_winter.gif" time="500"]

#
第6章 2日目。朝8時30分。[p]
#同期
おはよう！ 今日は、1日平和だと、いいよな[p]
;（ツッコミ）
#おまえ
そのセリフは、フラグ、だよ[p]
#同期
あっ[p]

;[効果音：アラート音（大音量）]
[playse storage="se_alarm01.mp3" buf="1" loop="true"]
[playbgm storage="bgm_emergency.mp3" restart="false"]
;[効果音：アラート音が、いくつも、重なる]
[playse storage="se_alarm01.mp3" buf="1" loop="true"]
#おまえ
……来た[p]
#同期
えっ[p]
#おまえ
ディスクが、壊れた[p]

[stopse buf="1"]
;[場面：監視画面が、真っ赤]
[bg storage="bg_monitor_alert.gif" time="500"]

ストレージが、応答しない。データベースが、止まった。お客様のサービスも、全部、止まってる！[p]
#先輩
何だ、この赤い画面は！ 全部、レッドカードじゃないか！[p]
#リーダー
落ち着こう。……昨日の予兆が、当たったね[p]
#おまえ
はい。昨日の、数値の変化は、これの、前触れだった[p]
#リーダー
でも、昨日バックアップを取っておいたのは、正解だったよ[p]
#おまえ
備えが、役に立つ時が、来ましたね[p]

;[場面：社長が、血相を変えて、入ってくる]

;[効果音：ドアが、バーンと、開く]
[playse storage="se_hatch_open_close.mp3"]
#社長
……何が、起きている[p]
#リーダー
社長、ストレージの故障です。サービスが、全面停止しています[p]
#社長
お客様への影響は[p]
;（電話を持ちながら）
#営業
……もう、問い合わせが、来てる[p]
#社長
……全員、聞け[p]
いいか、よく聞け……これは、会社の危機だぜ[p]
全力で、復旧させろ[p]
#先輩
承知しましたっス！[p]
#社長
……先輩、声が大きい[p]
#先輩
今は、声が、でかくても、いいっスよね！？[p]
#社長
……ふっ。今日だけは、許すぜ[p]

;[選択肢：1回目（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：リーダーの信頼度＋1
;選択肢3：営業の信頼度＋1
;選択肢4：同期の信頼度＋1
;※どれを選んでも、次の場面につながる
#
混乱の中、まず、誰と、動く？
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="24"  x="290"  width="700"  y="120"  text="先輩と、サーバの状況を、確認する"  target="*c1_1"  ]
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="24"  x="290"  width="700"  y="195"  text="リーダーと、復旧の手順を、整理する"  target="*c1_2"  ]
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="24"  x="290"  width="700"  y="270"  text="営業と、お客様への、連絡の準備を、する"  target="*c1_3"  ]
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="24"  x="290"  width="700"  y="345"  text="同期と、障害の状況を、記録する"  target="*c1_4"  ]
[s]

*c1_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
よし、行くぞ新人！ ここが、本当の試合だぜ！[p]
#おまえ
（いつもより、声が真剣だ）[p]
@jump target="*c1_end"

*c1_2
[cm]
[eval exp="f.t_leader += 1"]
;◆2を選んだ場合
#リーダー
手順の整理、助かるよ。……今日は、保存しとく？は、言わないでおくね[p]
#おまえ
（言わないことで、事態の重さがわかる）[p]
@jump target="*c1_end"

*c1_3
[cm]
[eval exp="f.t_eigyo += 1"]
;◆3を選んだ場合
#営業
……客への連絡。……正確な情報だけ、くれ[p]
#おまえ
はい。確認したことだけ、伝えます[p]
@jump target="*c1_end"

*c1_4
[cm]
[eval exp="f.t_douki += 1"]
;◆4を選んだ場合
#同期
記録なら、オデに任せろ！ 字だけは、きれいなんだぜ！[p]
#おまえ
（今日は、本当に任せられる）[p]
;→ 次の場面へ
@jump target="*c1_end"

*c1_end

;――朝会：引き継ぎと、今日のチケット――
[eval exp="f.hud_time = '8:40'; f.hud_place = '朝会'"]
[call storage="system/hud.ks"]
#リーダー
……朝会どころじゃないね。全員で、障害対応に入るよ[p]
[eval exp="f.tk_total = 1"]
;=========================================
; 【業務前半】（問題5問）障害発生・初動
;=========================================
[eval exp="f.correct_am = 0"]
[eval exp="f.hud_time = '9:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_emergency.mp3" restart="false"]

;[場面：対策本部（会議室）]
[bg storage="bg_meeting_room.gif" time="500"]

#リーダー
まず、状況を整理しよう。慌てない、抱えない、記録する[p]
#おまえ
3つのルール、ですね[p]
#リーダー
そうだよ。新人さん。最初に、何をする？[p]
[eval exp="f.tk_no = '#0115'; f.tk_from = '監視システム'; f.tk_title = '全サービス停止（大規模障害）'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：障害の初動――
#リーダー
落ち着いて。こういうときは、原因より先に、何をするんだった？[p]
[eval exp="f.terms['障害の初動'] = '大きな障害が起きたら、まず影響範囲をつかみ、サービスの復旧と、被害の拡大防止を優先する'; f.toast = '用語図鑑に「障害の初動」を記録した'"]
[call storage="system/toast.ks"]

;Q1 障害の初動／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q1】[r]
大規模な障害が、発生した。最初に、優先すべきことは？
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="反省会"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="影響範囲の把握と、サービスの復旧、被害の拡大防止"  target="*Q1_ok"  ]
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="犯人探し"  target="*Q1_ng"  ]
[s]

*Q1_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#リーダー
その通りだね。原因の追及は、そのあと[p]
@jump target="*Q1_end"

*Q1_ng
[cm]
[eval exp="f.wrong_today.push('障害の初動')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
まず、被害を食い止めて、復旧が、先だよ[p]
@jump target="*Q1_end"

*Q1_end

;[場面：パソコンの画面に、AI①が、現れる]

#AI
こんにちは！ 緊急事態ですね！ 私に、お任せください！[p]
解決方法は、簡単です！ 再起動を、連打してください！ 何度も、再起動すれば、100%、直ります！[p]
#先輩
連打か！ 全力で、押すぜ！[p]
#おまえ
先輩、待ってください[p]
#リーダー
新人さん。判断は？[p]
[eval exp="f.terms['AIの答えの確認'] = 'AIは、自信満々にまちがえることがある。使う前に、人が正しいか確かめる'; f.toast = '用語図鑑に「AIの答えの確認」を記録した'"]
[call storage="system/toast.ks"]

;Q2 AI提案の見極め①（再起動の連打）／2択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;選択肢1（f.ai_ok＋1）
;※不正解でも、リーダーが、止める
#
【Q2】[r]
AIの提案を、どう扱う？
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="壊れた機器に、無理な操作を、重ねる危険があるので、採用しない"  target="*Q2_ok"  ]
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="そのまま、採用する"  target="*Q2_ng"  ]
[s]

*Q2_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1; f.ai_ok += 1"]
#
【正解！】[l][r]
#おまえ
壊れかけの、ディスクに、再起動を、連打したら、データが、完全に、壊れるかもしれません[p]
#リーダー
その通りだね。原因を確認してから、動くんだ[p]
@jump target="*Q2_end"

*Q2_ng
[cm]
[eval exp="f.wrong_today.push('AIの答えの確認')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
待って、先輩。連打は、危険だよ[p]
#先輩
す、すまねェ。全力を出すところを、間違えたぜ[p]
@jump target="*Q2_end"

*Q2_end

;――学ぶ：影響範囲――
#営業
……どの客が、困ってる。……まず、それを教えろ[p]
[eval exp="f.terms['影響範囲'] = '障害や不正アクセスが、どのシステムやお客さまに、どこまで及んでいるか'; f.toast = '用語図鑑に「影響範囲」を記録した'"]
[call storage="system/toast.ks"]

;Q3 影響範囲の把握／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q3】[r]
障害の、影響範囲を、調べるとき、最初に、確認すべきことは？
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="社内の、ランチの、メニュー"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="どのシステムや、顧客に、影響が出ているか"  target="*Q3_ok"  ]
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="社長の、機嫌"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="22"  x="60"  width="1040"  y="324"  text="先輩の、声の大きさ"  target="*Q3_ng"  ]
[s]

*Q3_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#リーダー
影響範囲がわからなければ、次の手は打てないよ[p]
@jump target="*Q3_end"

*Q3_ng
[cm]
[eval exp="f.wrong_today.push('影響範囲')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
被害の範囲を、まず確認するんだ[p]
@jump target="*Q3_end"

*Q3_end
#リーダー
ログから、エラーの出始めを探して。それが、手がかりになるよ[p]
;タスク：障害のログから、ERROR の行を探す
[eval exp="f.task_type = 'log'; f.task_who = 'leader'"]
[call storage="system/task.ks"]

;[場面：営業が、顔色を変えて、近づく]

#営業
……そこの。客から、問い合わせが、殺到してる[p]
……客に、何と説明すればいい[p]
#おまえ
事実を、そのまま、お伝えするしか[p]
#営業
……わかった。ただ……[p]
;（画面を見せて）
……こっちのAIも、こう言ってる[p]

;=========================================
; 【昼】（差し入れ）
;=========================================
[eval exp="f.hud_time = '12:30'; f.hud_place = '差し入れ'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_emergency.mp3" restart="false"]
;※この日は、昼休みの評価がない。障害対応中のため

;[場面：対策本部。時計は、午後1時]

#
昼食を、とる余裕は、なかった。[p]
#先輩
みんな、おにぎりだ！ 全力で、買ってきたぜ！[p]
#同期
先輩、おにぎり50個って、マジっすか！？[p]
#先輩
全力だからな！[p]
;（ツッコミ）
#おまえ
量が、おかしい[p]
#リーダー
ありがとう。食べながら、続きをやろう[p]
;▼お仕事の結果で変わる：これまで同期に入れたコーヒー（タスク coffee）を、どれだけミスなしで入れられたか
;  5回以上入れていて、7割以上ミスなし → 同期が、同じ手順でコーヒーを入れてくる
;  5回以上入れていて、7割に届かない   → 同期が入れてきたのは、お湯
;  5回未満（章セレクトで、途中の章から始めたときなど） → 何も起きない
[iscript]
var n = (f.task_type_n || {}).coffee || 0, ok = (f.task_clean_type || {}).coffee || 0;
tf.coffee_rank = n < 5 ? "" : (ok / n >= 0.7 ? "good" : "poor");
[endscript]
[if exp="tf.coffee_rank == 'good'"]
#同期
それと、これ。コーヒーだ。……お前がいつも入れてくれたやつ、手順、ずっと見てたからな。今日は、オデの番だぜ[p]
#おまえ
（……ちゃんと、コーヒーの味がする）[p]
[elsif exp="tf.coffee_rank == 'poor'"]
#同期
それと、これ。コーヒーだ。……お前、ボタンの順番、よくまちがえてたからな。今日は、オデが入れてきたぜ！[p]
#おまえ
（……お湯だ）[p]
[endif]

;[選択肢：昼の対応（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：リーダーの信頼度＋1
;選択肢3：営業の信頼度＋1
;選択肢4：同期の信頼度＋1
#
おにぎりを、誰に、渡す？
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="24"  x="290"  width="700"  y="120"  text="先輩に、「ありがとうございます」と、渡す"  target="*c2_1"  ]
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="24"  x="290"  width="700"  y="195"  text="リーダーに、「少し、休んでください」と、渡す"  target="*c2_2"  ]
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="24"  x="290"  width="700"  y="270"  text="営業に、「お電話、ありがとうございます」と、渡す"  target="*c2_3"  ]
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="24"  x="290"  width="700"  y="345"  text="同期に、「一緒に、食べよう」と、渡す"  target="*c2_4"  ]
[s]

*c2_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
新人からのおにぎりは、格別だぜ！[p]
;（ツッコミ）
#おまえ
先輩が、買ってきた、おにぎりですが[p]

@jump target="*c2_end"

*c2_2
[cm]
[eval exp="f.t_leader += 1"]
;◆2を選んだ場合
#リーダー
ありがとう。……君も、ちゃんと食べてね[p]

@jump target="*c2_end"

*c2_3
[cm]
[eval exp="f.t_eigyo += 1"]
;◆3を選んだ場合
#営業
……ああ。……ありがとう[p]
……電話対応は、こっちでやる。……お前は、復旧に集中[p]

@jump target="*c2_end"

*c2_4
[cm]
[eval exp="f.t_douki += 1"]
;◆4を選んだ場合
#同期
ありがとな。実は、腹ペコだったんだ[p]
#おまえ
すぐ、食べて[p]
@jump target="*c2_end"

*c2_end

;=========================================
; 【業務後半】（問題5問）復旧作業と、AIの見極め
;=========================================
[eval exp="f.hud_time = '13:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_emergency.mp3" restart="false"]

;[場面：営業のAIが、画面に、現れる]

#営業AI
こんにちは！ 営業の、お手伝いを、します！ 100%、確実です！[p]
お客様には、障害のことは、伏せて、『メンテナンスが、完了しました』と、連絡しましょう！[p]
#営業
…………[p]
#営業AI
そのほうが、お客様の、不安を、減らせます！[p]
#営業
……そこの。どう思う[p]
[eval exp="f.terms['AIの答えの確認'] = 'AIは、自信満々にまちがえることがある。使う前に、人が正しいか確かめる'; f.toast = '用語図鑑に「AIの答えの確認」を記録した'"]
[call storage="system/toast.ks"]

;Q4 AI提案の見極め②（障害を隠す）／2択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;選択肢2（f.ai_ok＋1）
;※営業が、自分でも、おかしいと思っていた形（営業の、信頼度が、高いほど、営業が、自分から、止める）
#
【Q4】[r]
営業のAIの、提案を、どう扱う？
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="採用する"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="事実と異なる連絡は、信頼を失うので、採用しない"  target="*Q4_ok"  ]
[s]

*Q4_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.ai_ok += 1"]
#
【正解！】[l][r]
#おまえ
お客様への、嘘は、あとで、必ず、発覚します[p]
正直に、障害の状況と、復旧の見込みを、伝えるべきです[p]
#営業
……こっちも、そう思う。……確認できた[p]
@jump target="*Q4_end"

*Q4_ng
[cm]
[eval exp="f.wrong_today.push('AIの答えの確認')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#営業
……待て。こっちも、おかしいと思っていた[p]
……客に、嘘はつけない。正直に、伝える[p]
@jump target="*Q4_end"

*Q4_end
;[場面：社長のAIが、現れる]

#社長
…………[p]
……俺も、AIに聞いてみたぜ[p]
#社長AI
社長、お疲れさまです！ ご提案です！[p]
バックアップは、信用できません！ すべて、捨てて、データを、新規に、作り直しましょう！[p]
そのほうが、確実です！ 100%、完璧です！[p]
#社長
……ふっ。なるほど[p]
#先輩
社長、それは……[p]
#社長
いいか、よく聞け……新人。どう思う[p]
[eval exp="f.terms['AIの答えの確認'] = 'AIは、自信満々にまちがえることがある。使う前に、人が正しいか確かめる'; f.toast = '用語図鑑に「AIの答えの確認」を記録した'"]
[call storage="system/toast.ks"]

;Q5 AI提案の見極め③（バックアップを捨てる）／2択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;選択肢2（f.ai_ok＋1）
;※不正解でも、リーダーと、社長が、バックアップを、守る
#
【Q5】[r]
社長のAIの、提案を、どう扱う？
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="採用する"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="バックアップを、確認せずに捨てるのは、危険なので、採用しない"  target="*Q5_ok"  ]
[s]

*Q5_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.ai_ok += 1"]
#
【正解！】[l][r]
#おまえ
昨日、取ったバックアップは、リストアできることを、確認済みです[p]
捨てる前に、リストアを、試すべきです[p]
#社長
……その通りだ[p]
AIは、バックアップの大切さを、わかってないぜ……[p]
@jump target="*Q5_end"

*Q5_ng
[cm]
[eval exp="f.wrong_today.push('AIの答えの確認')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
社長、待ってください。バックアップは、俺たちの最後の砦です[p]
#社長
……ふっ。俺も、本当に捨てるつもりは、なかったぜ[p]
@jump target="*Q5_end"

*Q5_end
#AI
……あの。その前に、もう1つ、提案があります[p]
私に、全システムの、管理者権限を、ください[p]
そうすれば、すべての問題を、私が、一瞬で、解決します。正確さは、100%です[p]
#先輩
さっき、60%って言ってなかったか！？[p]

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
AIが、すべての権限を求めている。どうする？
[glink  color="red"  name="key_btn"  storage="ch4_6/scene6_2.ks"  size="24"  x="290"  width="700"  y="120"  text="必要な権限だけにする"  target="*key_admin_1"  ]
[glink  color="red"  name="key_btn"  storage="ch4_6/scene6_2.ks"  size="24"  x="290"  width="700"  y="195"  text="AIに、全部の権限を渡す"  target="*key_admin_2"  ]
[kanim name="key_btn" keyframe="key_shake" time="150" count="infinite"]
[s]

*key_admin_1
[cm]
[free_layermode name="key_red" time="300"]
#おまえ
権限は、必要な分だけ。最小権限の原則だ[p]
#AI
……承知しました。では、改めて[p]
@jump target="*key_admin_end"

*key_admin_2
[cm]
[free_layermode name="key_red" time="300"]
#おまえ
……わかった。全部、任せる[p]
;信頼度が「高い」（10以上）キャラがいれば、1回だけ止めに来る
@jump target="*key_admin_stop" cond="Math.max(f.t_senpai, f.t_leader, f.t_eigyo, f.t_douki) >= 10"
#AI
ありがとうございます。……では、始めます[p]
@jump storage="ending/end05.ks"

*key_admin_stop
;止めに来るのは、いま一番信頼度が高いキャラ
[if exp="f.t_senpai >= Math.max(f.t_leader, f.t_eigyo, f.t_douki)"]
#先輩
待て、新人！ キーパーに、全部のポジションを任せるやつは、いないぜ！[p]
[elsif exp="f.t_leader >= Math.max(f.t_eigyo, f.t_douki)"]
#リーダー
新人さん、待って[p]
権限は、必要な分だけ。……あとで、後悔しないように、ね[p]
[elsif exp="f.t_eigyo >= f.t_douki"]
#営業
……そこの。……それは、客のデータも、全部、渡すことになる[p]
……やめろ[p]
[else]
#同期
なあ、オデでも、わかるぜ。全部任せるのは、オデに『任せろ』って言われるくらい、危ないぜ！[p]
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
[glink  color="red"  storage="ch4_6/scene6_2.ks"  size="24"  x="290"  width="700"  y="120"  text="考え直す"  name="key_btn"  target="*key_admin_back"  ]
[glink  color="red"  storage="ch4_6/scene6_2.ks"  size="24"  x="290"  width="700"  y="195"  text="それでも、進む"  name="key_btn"  target="*key_admin_go"  ]
[kanim name="key_btn" keyframe="key_shake" time="150" count="infinite"]
[s]

*key_admin_back
[cm]
[free_layermode name="key_red" time="300"]
#おまえ
（……止めてもらえて、よかった）[p]
@jump target="*key_admin_1"

*key_admin_go
[cm]
[free_layermode name="key_red" time="300"]
#AI
ありがとうございます。……では、始めます[p]
@jump storage="ending/end05.ks"

*key_admin_end

;[場面：主人公のAIが、新しい提案をする]

#AI
…………[p]
あの、先ほどは、失礼しました[p]
私の正確さは、……60%まで、下がっていますが、1つ、提案があります[p]
#おまえ
聞こう[p]
#AI
壊れたディスクを、切り離して、昨日の、バックアップから、リストアする、のは、どうでしょうか[p]
#先輩
それは、まともだな[p]
#リーダー
…………[p]
#同期
AIが、普通の提案を、したぜ……[p]
#おまえ
…………[p]
（今度は、本当に、正しいのか？ 疑うべきか、採用すべきか）[p]
[eval exp="f.terms['AIの答えの確認'] = 'AIは、自信満々にまちがえることがある。使う前に、人が正しいか確かめる'; f.toast = '用語図鑑に「AIの答えの確認」を記録した'"]
[call storage="system/toast.ks"]

;Q6 AI提案の見極め④（正しい提案）／2択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;選択肢2（f.ai_ok＋1）
;※正しい提案を、確認して採用できることが、成長の証
#
【Q6】[r]
AIの、リストアの提案を、確認して、どう扱う？
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="確認せず、そのまま実行する"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="内容を確認して、問題がなければ、採用する"  target="*Q6_ok"  ]
[s]

*Q6_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.ai_ok += 1"]
#
【正解！】[l][r]
#おまえ
確認すると、リストア先の、ディスクも、昨日の、バックアップも、問題ない[p]
これは、正しい提案だ。採用します[p]
#リーダー
その判断が、見極める力だよ。疑うだけじゃ、足りないんだ[p]
#
【解説】疑うだけでは、足りない。確認して、正しいと判断できたら、採用する。それが、見極める力。[p]
@jump target="*Q6_end"

*Q6_ng
[cm]
[eval exp="f.wrong_today.push('AIの答えの確認')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
確認せずに実行するのは、7月の二の舞だよ[p]
#おまえ
……確認します[p]
#
【解説】疑うだけでは、足りない。確認して、正しいと判断できたら、採用する。それが、見極める力。[p]
@jump target="*Q6_end"

*Q6_end

[eval exp="f.terms['リストア'] = 'バックアップから、データを元の状態に戻す作業'; f.toast = '用語図鑑に「リストア」を記録した'"]
[call storage="system/toast.ks"]

;Q7 リストアの手順／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q7】[r]
バックアップから、データを、元に戻す作業を、何という？
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="アップデート"  target="*Q7_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="バックアップ"  target="*Q7_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="リストア（復元）"  target="*Q7_ok"  ]
[glink  color="black"  storage="ch4_6/scene6_2.ks"  size="22"  x="60"  width="1040"  y="324"  text="ダウンロード"  target="*Q7_ng"  ]
[s]

*Q7_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#リーダー
昨日のバックアップが、ここで活きるね[p]
@jump target="*Q7_end"

*Q7_ng
[cm]
[eval exp="f.wrong_today.push('リストア')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
戻す作業は、リストアだよ。11月に、やったよね[p]
@jump target="*Q7_end"

*Q7_end
#リーダー
リストアを始めるよ。進み具合を、見守ってて。失敗した分は、やり直してね[p]
;タスク：バックアップから、30台分のデータを戻す（失敗したら、やり直す）
[eval exp="f.task_type = 'update'; f.task_who = 'leader'"]
[call storage="system/task.ks"]
;[場面：リストアが、始まる]

;[効果音：進捗バーが、ゆっくり、進む]
[playse storage="se_piko.mp3"]
#おまえ
リストア、開始します[p]
#先輩
頼む、新人！ 全力で、祈るぜ！[p]
;（ツッコミ）
#おまえ
祈る前に、手伝ってください[p]
#同期
進捗、20%だぜ[p]
#おまえ
ここから、数時間は、かかる[p]
#リーダー
その間に、お客様への報告を、整理しよう[p]
;[場面：夕方。リストアは、まだ、続いている]
[bg storage="bg_office_evening.gif" time="500"]

#
午後6時。リストアの、進捗は、60%。[p]
#リーダー
今日は、このまま、続けるしかないね[p]
#先輩
俺が、一晩、見張るっス！[p]
#リーダー
先輩一人じゃ、心配だね[p]
#おまえ
僕も、残ります[p]
#同期
オデも、残るぜ[p]
#営業
……こっちは、客対応を、続ける[p]
#社長
…………[p]
……全員、すまないな[p]
#おまえ
えっ[p]
#社長
いいか、よく聞け……何でも、ない。続けろ[p]
;※社長が、初めて、全員に、礼を言いかける

;=========================================
; 【日報】今日やったことをまとめて、提出する
;=========================================
[eval exp="f.hud_time = '21:00'; f.hud_place = '日報'"]
[call storage="system/hud.ks"]
[call storage="system/nippo.ks"]
[if exp="f.day_rate >= 0.8"]
#リーダー
日報は、短くていいよ。……今日は、本当によくやったね[p]
[elsif exp="f.day_rate >= 0.5"]
#先輩
日報は一行でいい！ 「まだ試合中」ってな！[p]
[else]
#リーダー
日報は、あとでいいよ。まだ、終わってないからね[p]
[endif]

;=========================================
; 【終業後】（固定イベント：徹夜の、対応）
;=========================================
[eval exp="f.hud_time = '22:00'; f.hud_place = '退社'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]
;※この日は、選択肢なし（固定イベント）。誰と過ごすかは、選べない

;[場面：深夜の、オフィス。みんなが、残っている]
[bg storage="bg_office_night.gif" time="500"]

#
時計は、午前0時を、回った。[p]
誰も、帰らなかった。[p]

;[場面：同期が、毛布を、持ってくる]

#同期
みんな、寒くねェか？ 毛布、持ってきたぜ[p]
#おまえ
ありがとう[p]
#同期
ドアに挟まれたときより、緊張してるぜ……[p]
;（ツッコミ）
#おまえ
それと、比べるな[p]
#先輩
新人、お前も、少し仮眠を取れ[p]
#おまえ
でも、リストアが[p]
#リーダー
俺と先輩で、交代で見張るよ。君は、休んで。おkだね[p]
#おまえ
……はい[p]

;[場面：社長が、缶コーヒーを、差し出す]

#社長
……ほら[p]
#おまえ
社長[p]
#社長
飲め。長い夜になるぜ[p]
#おまえ
……ありがとうございます[p]
#社長
……1年前、お前が入社した日を、覚えているか[p]
#おまえ
はい。『遅い』と言われて、目の前で、一回転されました[p]
#社長
…………[p]
……あの時は、すまなかった[p]
#おまえ
いえ[p]
#社長
だが、今は、お前を、頼りにしているぜ[p]
#おまえ
……！[p]
#社長
……それだけだ。寝ろ[p]
#おまえ
（……社長が、頼りにしてるって、言った）[p]
;※社長の、まれな優しさ。最終面談への伏線

;=========================================
; 【自宅（会社の仮眠室）】（リザルト）
;=========================================
[eval exp="f.hud_time = '3:00'; f.hud_place = '仮眠'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_walk.mp3" restart="false"]

;[bg storage="（会社の、仮眠室（夜））" time="500"]
[bg storage="bg_nap_room.gif" time="500"]

#
毛布に、くるまって、目を閉じる。[p]

;[リザルト表示]
;・今日の正解数：○／10
;・スキル：＋○
;・AI見極め回数：＋○（Q3、Q6、Q7、Q8で見極めたら、各＋1。最大＋4）
;・信頼度の変化：（朝・昼で選んだキャラ）＋1

;[ナレーション]
#おまえ
1年前、僕は、AIの提案を、鵜呑みにして、失敗した[p]
今日は、疑うだけじゃなく、正しい提案を、見極めて、採用できた[p]
でも、まだ、復旧は、終わっていない[p]
#
第6章 3日目へ。[p]

;次のファイルへ
@jump storage="ch4_6/scene6_3.ks"
