;=========================================
; 第4章 3日目（9月9日）
; 「仕事の1日」の形：夜明けの報告 → チケット #0916（パッチの当て忘れ・★キー選択肢）→ 昼休み → #0917（再発防止と、責めない振り返り）→ 日報 → 終業後 → 自宅
; この日の問題：パッチ・マルウェアの感染防止・影響範囲・個人情報取扱事業者の義務・AIの答えの確認・再発防止
;   右上に「今の状況」（system/hud.ks）、チケットは system/ticket.ks、タスクは system/task.ks、日報は system/nippo.ks
;=========================================

*start
[cm]
[clearfix]
[start_keyconfig]

;日の始まりの演出
[eval exp="f.tr_date = '9月9日'; f.tr_skip = ''"]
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
第4章 3日目。午前6時。[p]
主人公は、一睡も、していない。[p]
#おまえ
……原因が、わかった[p]
不正アクセスの、入口は、ある古いサーバの、脆弱性だ[p]
修正プログラム（パッチ）が、当たっていなかった[p]

;[場面：主人公が、リーダーに、電話をかける]

リーダー、おはようございます。夜間の件で、報告があります[p]
#リーダー
おやおや、どうしたんだい。早いね[p]
#おまえ
午前2時に、不正アクセスの疑いを、検知しました[p]
ログは、保全してあります。疑わしいアカウントは、一時停止しました[p]
#リーダー
……詳しく、聞かせて[p]
#おまえ
原因は、パッチの、当て忘れのようです[p]
#リーダー
…………[p]
よく、一人でそこまでやったね[p]
#おまえ
いえ。電話で、助言をもらいました[p]
#リーダー
それも含めて、だよ。すぐ戻るね。……あ、大事な話の前に、ここで保存しとく？[p]
#おまえ
（……今は、それどころじゃない）[p]
;[選択肢：1回目（エスカレーションの判断・3択）]
;選択肢1：リーダーの信頼度＋1
;選択肢2：営業の信頼度＋1
;選択肢3：信頼度の増減なし
;※どれを選んでも、物語は進む。ただし、1と2は、判断と報告ができた、というボーナス（f.escalate＋1）
#
リーダーが戻る前に、誰に、報告を、入れておく？
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="24"  x="290"  width="700"  y="120"  text="社長に、すぐ、状況を報告する"  target="*c1_1"  ]
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="24"  x="290"  width="700"  y="195"  text="営業に、お客様への影響の、有無を、確認する"  target="*c1_2"  ]
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="24"  x="290"  width="700"  y="270"  text="誰にも報告せず、リーダーの帰りを、待つ"  target="*c1_3"  ]
[s]

*c1_1
[cm]
[eval exp="f.t_leader += 1"]
;◆1を選んだ場合
#おまえ
社長、おはようございます。夜間の件で、至急の報告です[p]
#社長
……何があった[p]
#おまえ
不正アクセスの疑いがあり、すでに、被害の拡大は止めています[p]
#社長
……詳しく、話せ[p]
#おまえ
はい[p]
;※社長は、奇行も「いいか、よく聞け」もなく、最後まで聞く

@jump target="*c1_end"

*c1_2
[cm]
[eval exp="f.t_eigyo += 1"]
;◆2を選んだ場合
#おまえ
営業さん、夜間に、不正アクセスの疑いがありました[p]
お客様のデータには、影響が出ていない、はずですが、確認をお願いします[p]
#営業
…………[p]
……すぐ、客の窓口に確認する。……よく、連絡してきた[p]
;※営業は、素早く動く。主人公への評価が、上がる

@jump target="*c1_end"

*c1_3
[cm]
;◆3を選んだ場合
#おまえ
（リーダーが戻るまで、待とう）[p]
（……でも、本当に、それでいいのかな）[p]
#
やがて、リーダーが戻ってきた。[p]
#リーダー
報告が、遅いね。社長にも、すぐ伝えようか[p]
#おまえ
はい[p]
;※遅れた分は、少しだけ、リーダーに、指摘される（信頼度は、変わらない）
;→ 次の場面へ
@jump target="*c1_end"

*c1_end

;――朝会：引き継ぎと、今日のチケット――
[eval exp="f.hud_time = '7:00'; f.hud_place = '朝会'"]
[call storage="system/hud.ks"]
#リーダー
朝会……というか、夜明けの報告会だね。今日のお仕事は2件だよ[p]
[eval exp="f.tk_total = 2"]
;[場面：リーダーと先輩が、戻ってくる]

;[効果音：ドアが、勢いよく開く]
[playse storage="se_hatch_open_close.mp3"]
#先輩
新人！ 無事か！[p]
#リーダー
新人さん。状況を、見せて[p]
#おまえ
はい。こちらが、ログと、対応の記録です[p]
#リーダー
……記録も、きちんと残してあるね[p]
#先輩
ログも、消してないな！ ナイスセーブだぜ！[p]
#おまえ
消さない、っていうか、消せなかった、というか[p]
#先輩
何だ、それは！[p]
#リーダー
ははは。7月の教訓だね[p]

;=========================================
; 【業務前半】（問題5問）パッチと脆弱性対策
;=========================================
[eval exp="f.correct_am = 0"]
[eval exp="f.hud_time = '8:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：小会議室]
[bg storage="bg_meeting_small.gif" time="500"]

#リーダー
まず、今回の原因を、整理しよう[p]
パッチの当て忘れ。つまり、修正プログラムを、適用していなかった[p]
#先輩
……すまねェ。それは、俺の担当だった[p]
#おまえ
え[p]
#先輩
研修の前に、当てる予定だった。当て忘れた[p]
全力で、当て忘れたぜ！[p]
;（たまたま通りがかり）
#同期
全力で当て忘れたって、何っすか[p]
#先輩
そこは、深く聞くな！[p]

;先輩の信頼度が、基準（6）に届いていないときだけ、このキー選択肢が出る
[if exp="f.t_senpai < 6"]
#おまえ
（……この人のせいで、昨日は、一睡も、できなかったんだよな）[p]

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
パッチを当て忘れた先輩に、どう言う？
[glink  color="red"  name="key_btn"  storage="ch4_6/scene4_3.ks"  size="24"  x="290"  width="700"  y="120"  text="「次から、一緒に確認しましょう」と言う"  target="*key_blame_1"  ]
[glink  color="red"  name="key_btn"  storage="ch4_6/scene4_3.ks"  size="24"  x="290"  width="700"  y="195"  text="「全部、先輩のせいです！」と責め立てる"  target="*key_blame_2"  ]
[kanim name="key_btn" keyframe="key_shake" time="150" count="infinite"]
[s]

*key_blame_1
[cm]
[free_layermode name="key_red" time="300"]
#先輩
……お、おう。すまねェ。次は、ダブルチェックだぜ！[p]
@jump target="*key_blame_end"

*key_blame_2
[cm]
[free_layermode name="key_red" time="300"]
#おまえ
（……もう、我慢できない）[p]
;信頼度が「高い」（10以上）キャラがいれば、1回だけ止めに来る
@jump target="*key_blame_stop" cond="Math.max(f.t_senpai, f.t_leader, f.t_eigyo, f.t_douki) >= 10"
#おまえ
全部、先輩のせいです！ 僕の睡眠時間を、返してください！[p]
#先輩
…………[p]
……今、何て言った？[p]
@jump storage="ending/end09.ks"

*key_blame_stop
;止めに来るのは、いま一番信頼度が高いキャラ
[if exp="f.t_senpai >= Math.max(f.t_leader, f.t_eigyo, f.t_douki)"]
#先輩
……言いたいことは、わかるぜ。でも、その前に、一回、深呼吸しろ[p]
[elsif exp="f.t_leader >= Math.max(f.t_eigyo, f.t_douki)"]
#リーダー
新人さん、ちょっと待って[p]
ふりかえりは、人を責めるためじゃないよ。次に、どうするかを、話そう[p]
[elsif exp="f.t_eigyo >= f.t_douki"]
#営業
……そこの。それは、言うな[p]
……責めても、客は、喜ばない[p]
[else]
#同期
なあ、待てよ。オデも、毎日ドアに挟まって、迷惑かけてるけどよ[p]
先輩は、一度も、オデを、責めなかったぜ[p]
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
[glink  color="red"  storage="ch4_6/scene4_3.ks"  size="24"  x="290"  width="700"  y="120"  text="考え直す"  name="key_btn"  target="*key_blame_back"  ]
[glink  color="red"  storage="ch4_6/scene4_3.ks"  size="24"  x="290"  width="700"  y="195"  text="それでも、進む"  name="key_btn"  target="*key_blame_go"  ]
[kanim name="key_btn" keyframe="key_shake" time="150" count="infinite"]
[s]

*key_blame_back
[cm]
[free_layermode name="key_red" time="300"]
#おまえ
（……止めてもらえて、よかった）[p]
@jump target="*key_blame_1"

*key_blame_go
[cm]
[free_layermode name="key_red" time="300"]
#おまえ
全部、先輩のせいです！ 僕の睡眠時間を、返してください！[p]
#先輩
…………[p]
……今、何て言った？[p]
@jump storage="ending/end09.ks"

*key_blame_end

[endif]

;※先輩が、自分の、ミスを、認める
[eval exp="f.tk_no = '#0916'; f.tk_from = 'リーダー'; f.tk_title = 'パッチの当て忘れの調査と、対応'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：パッチ――
#リーダー
パッチは、いつ当てるのが正解だったかな。昨日の話を、思い出してね[p]
[eval exp="f.terms['パッチ'] = 'ソフトの不具合や弱点を直すための、修正プログラム。感染する前に当てる'; f.toast = '用語図鑑に「パッチ」を記録した'"]
[call storage="system/toast.ks"]

;Q1 パッチ管理／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q1】[r]
OS、ミドルウェア及びアプリケーションに適用するセキュリティパッチに関する記述のうち、適切なものはどれか。
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="ウイルス感染予防として適用すべきである。"  target="*Q1_ok"  ]
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="ウイルスに感染した場合に適用すべきである。"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="現在の機能に満足している場合は、パッチが提供されても適用する必要はない。"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="22"  x="60"  width="1040"  y="324"  text="サポートが終了したソフトウェアは、それまでのパッチを全て適用していれば、安全に使い続けられる。"  target="*Q1_ng"  ]
[s]

*Q1_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#リーダー
そう。パッチは、当てるまで、意味がないんだ[p]
#
【解説】パッチは、ソフトの弱点を直すためのもの。感染してから当てても遅いので、感染する前に当てて、弱点をふさぐ。サポートが終わると、新しい弱点が見つかっても、パッチは出なくなる。[p]
@jump target="*Q1_end"

*Q1_ng
[cm]
[eval exp="f.wrong_today.push('パッチ')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
見つかった弱点を、直すのが、パッチだよ[p]
#
【解説】パッチは、ソフトの弱点を直すためのもの。感染してから当てても遅いので、感染する前に当てて、弱点をふさぐ。サポートが終わると、新しい弱点が見つかっても、パッチは出なくなる。[p]
@jump target="*Q1_end"

*Q1_end

;――学ぶ：マルウェアの感染防止――
#先輩
マルウェアは、ソフトの穴から入ってくる！ だから、穴をふさぐのが一番の守備だ！[p]
#リーダー
パソコンを盗まれたときの対策と、ウイルスの対策は、別物だから、気をつけてね[p]
[eval exp="f.terms['マルウェアの感染防止'] = 'マルウェアはソフトの弱点から入るので、パッチで弱点をふさぐのが有効。ディスクのパスワードは、紛失や盗難への対策'; f.toast = '用語図鑑に「マルウェアの感染防止」を記録した'"]
[call storage="system/toast.ks"]

;Q2 マルウェアの感染防止／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;問題文が長いので、メッセージ欄を上に広げる（選択肢の下まで。答えたら元に戻す）
[position layer="message0" page="fore" top="388" height="320"]
[font size="22"]
#
【Q2】[r]
職場のPCで、マルウェア対策ソフトを導入しているが、それに加えて、マルウェアの感染防止に有効な対策を、a〜cから全て挙げたものはどれか。[r]
a　OSのセキュリティパッチ（修正モジュール）の適用[r]
b　起動ドライブのハードディスクへのパスワード設定[r]
c　複雑かつ十分な長さをもつログインパスワードの導入
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="a"  target="*Q2_ok"  ]
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="a、b"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="b"  target="*Q2_ng"  ]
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
その通りだね。更新を、サボらないこと[p]
#
【解説】マルウェアは、ソフトの弱点（脆弱性）から入り込む。パッチで弱点をふさぐのは、感染防止に有効。HDDのパスワードは、PCの紛失や盗難のときの対策で、感染は防げない。[p]
@jump target="*Q2_end"

*Q2_ng
[cm]
[eval exp="f.wrong_today.push('マルウェアの感染防止')"]
[resetfont]
[position layer="message0" page="fore" top="488" height="220"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
パッチで弱点をふさぐのが、感染防止の基本だよ。HDDのパスワードは、盗難に備える対策なんだ[p]
#
【解説】マルウェアは、ソフトの弱点（脆弱性）から入り込む。パッチで弱点をふさぐのは、感染防止に有効。HDDのパスワードは、PCの紛失や盗難のときの対策で、感染は防げない。[p]
@jump target="*Q2_end"

*Q2_end
#リーダー
あの古いサーバも含めて、全部の機械に、パッチを当てよう[p]
;タスク：30台に、セキュリティパッチを当てる（失敗したら、やり直す）
[eval exp="f.task_type = 'update'; f.task_who = 'leader'"]
[call storage="system/task.ks"]

;――学ぶ：影響範囲――
#リーダー
まず知りたいのは「どこまで、被害が広がってるか」。それを「影響範囲」っていうよ[p]
[eval exp="f.terms['影響範囲'] = '障害や不正アクセスが、どのシステムやデータに、どこまで及んでいるか'; f.toast = '用語図鑑に「影響範囲」を記録した'"]
[call storage="system/toast.ks"]

;Q3 影響範囲の確認／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q3】[r]
不正アクセスの被害を、調べるとき、まず、確認すべきことは？
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="先輩の、声の大きさ"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="影響を受けた、システムやデータの範囲"  target="*Q3_ok"  ]
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="社長の、機嫌"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="22"  x="60"  width="1040"  y="324"  text="社内の、ランチの、メニュー"  target="*Q3_ng"  ]
[s]

*Q3_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#リーダー
影響範囲がわからないと、次の手が打てないからね[p]
#
【解説】どこまで被害が、及んでいるか（影響範囲）を、確認することが、対応の第一歩。[p]
@jump target="*Q3_end"

*Q3_ng
[cm]
[eval exp="f.wrong_today.push('影響範囲')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
被害の範囲を、まず確認する。これは、基本だよ[p]
#
【解説】どこまで被害が、及んでいるか（影響範囲）を、確認することが、対応の第一歩。[p]
@jump target="*Q3_end"

*Q3_end
[call storage="system/ticket.ks" target="*close"]
;[場面：業務前半の終わり]

#リーダー
前半は、ここまでだね。お昼にしよう[p]
#先輩
ハーフタイムだ！ 新人、今日は、俺がおごるぜ！[p]
#おまえ
ほんとですか[p]
#先輩
全力で、おごるぜ！[p]
;（ツッコミ）
#おまえ
全力で、ってつけないでください[p]

;=========================================
; 【昼休み】（先輩の評価）
;=========================================
[eval exp="f.hud_time = '12:00'; f.hud_place = '昼休み'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_easygoing.mp3" restart="false"]

;[場面：社員食堂]
[bg storage="bg_cafeteria.gif" time="500"]

#先輩
前半の成績、見せてみろ！[p]

;▼分岐（午前の正解数 f.correct_am で切り替え）
[if exp="f.correct_am >= 3"]
;◆3問とも正解のとき
#先輩
よくできてるぜ！ 夜勤明けとは、思えないな！[p]

[elsif exp="f.correct_am >= 2"]
;◆2問正解のとき
#先輩
いい調子だぜ！ 無理するなよ！[p]

[else]
;◆1問以下のとき
#先輩
ドンマイだ！ 夜勤明けだぜ。疲れてるのは、当然だ！[p]
[endif]

;[場面：先輩が、改まって、謝る]

#先輩
新人[p]
#おまえ
はい[p]
#先輩
今回の件、俺が、パッチを当て忘れた[p]
お前に、夜、大変な思いをさせた。……本当に、すまねェ[p]
#おまえ
先輩……[p]

;[選択肢：2回目（先輩への返事・信頼度）]
;選択肢1：先輩の信頼度＋2
;選択肢2：先輩の信頼度＋1
;選択肢3：先輩の信頼度＋1（先輩が、豪快に笑う）
;※どれを選んでも、先輩の信頼度は、上がる。ただし、返事で、先輩の反応が、変わる（変数を入れる段階で追加する）
#
先輩に、何と、声をかける？
;選択肢のボタンの間かくがそろっていなかったので、横に広げて1行にし、縦の間かくを75にそろえた
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="24"  x="60"  width="1040"  y="120"  text="「誰にでも、ミスは、あります。次に活かしましょう」"  target="*c2_1"  ]
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="24"  x="60"  width="1040"  y="195"  text="「正直、怖かったです。でも、乗り切れました」"  target="*c2_2"  ]
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="24"  x="60"  width="1040"  y="270"  text="「先輩のせいですよ」と、冗談で返す"  target="*c2_3"  ]
[s]

*c2_1
[cm]
[eval exp="f.t_senpai += 2"]
;◆1を選んだ場合
#先輩
……ありがとな。お前は、立派な後輩だぜ[p]
今度は、俺が、全力でお前を守る！ ゴールキーパーは、俺だ！[p]
#おまえ
ありがとうございます[p]

@jump target="*c2_end"

*c2_2
[cm]
[eval exp="f.t_senpai += 1"]
;◆2を選んだ場合
#先輩
……そうか。怖かったか[p]
それでも、乗り切った。それが、一番大事だぜ！[p]
次は、俺がそばにいる！[p]

@jump target="*c2_end"

*c2_3
[cm]
[eval exp="f.t_senpai += 1"]
;◆3を選んだ場合
#先輩
ハッハッハ！ 言うじゃないか！[p]
確かに、俺のせいだ！ 反論は、できねェ！[p]
;（ツッコミ）
#おまえ
そこは、反論して、ください[p]
;→ 次の場面へ
@jump target="*c2_end"

*c2_end

;[場面：営業が、近づく]

#営業
……そこの[p]
#おまえ
はい[p]
#営業
……客のデータへの影響。確認できなかった[p]
……客への説明も、済んだ[p]
#おまえ
ありがとうございます[p]
#営業
……昨日の夜。すぐ報告があったから、早く動けた[p]
……報告の遅れは、被害を広げる。……わかってきたな[p]
#おまえ
6月に、営業さんに、教わりました[p]
#営業
……覚えてたか。……悪くない[p]
;※第2章4日目の、営業への報告の失敗が、ここで活きる
#同期
徹夜明けだろ！ コーヒー、飲め飲め！ ……入れるのは、お前だけどな！[p]
;タスク：徹夜明けのコーヒーを入れる
[eval exp="f.task_type = 'coffee'; f.task_who = 'douki'"]
[call storage="system/task.ks"]

;=========================================
; 【業務後半】（問題5問）再発防止と、責めない振り返り
;=========================================
[eval exp="f.hud_time = '13:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：午後・会議室。振り返りの、会議]
[bg storage="bg_meeting_room.gif" time="500"]

#リーダー
今回の件を、振り返ろうか[p]
#
社長が、会議室に、入ってきた。[p]

;[場面：社長が、座る]

#社長
……報告は、受けたぜ[p]
#おまえ
はい[p]
#社長
…………[p]
新人。なぜ、一人で判断せずに、リーダーと俺に、すぐ連絡した[p]
#おまえ
……判断に、迷ったら、報告する。それが、運用の、ルールだと思ったからです[p]
#社長
…………[p]
7月の時は、どうだった[p]
#おまえ
……確認せず、実行して、失敗しました[p]
#社長
今回は[p]
#おまえ
確認して、報告して、判断しました[p]
#社長
……ふっ[p]
それができるなら、いい[p]
#おまえ
はい[p]
[eval exp="f.tk_no = '#0917'; f.tk_from = '社長'; f.tk_title = '再発防止の報告書（責めない振り返り）'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：個人情報取扱事業者の義務――
#営業
……客の情報を預かる会社には、法律の義務がある[p]
……自分の会社だけじゃない。仕事を任せた先まで、ちゃんと見張る責任がある[p]
[eval exp="f.terms['個人情報取扱事業者の義務'] = '個人情報を預かる会社は、自社だけでなく、仕事を任せた委託先まで、安全に守るよう監督する義務がある'; f.toast = '用語図鑑に「個人情報取扱事業者の義務」を記録した'"]
[call storage="system/toast.ks"]

;Q4 個人情報取扱事業者の義務／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q4】[r]
個人情報保護法における、個人情報取扱事業者の義務はどれか。
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="個人情報の安全管理が図られるよう、業務委託先を監督する。"  target="*Q4_ok"  ]
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="個人情報の安全管理を図るため、行政によるシステム監査を受ける。"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="個人情報の利用に関して、監督官庁に届出を行う。"  target="*Q4_ng"  ]
[s]

*Q4_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#リーダー
個人情報を預かる側の、義務だね[p]
#
【解説】個人情報を預かる事業者は、自社だけでなく、預けた先（委託先）まで含めて、安全に守る責任がある。届出や監査、マークの取得は、法律上の義務ではない。[p]
@jump target="*Q4_end"

*Q4_ng
[cm]
[eval exp="f.wrong_today.push('個人情報取扱事業者の義務')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
預かった個人情報は、委託先まで含めて、守る責任があるんだ[p]
#
【解説】個人情報を預かる事業者は、自社だけでなく、預けた先（委託先）まで含めて、安全に守る責任がある。届出や監査、マークの取得は、法律上の義務ではない。[p]
@jump target="*Q4_end"

*Q4_end
;[場面：AIが、画面に、現れる]

#AI
こんにちは！ 報告書の、お手伝いを、します！ 100%、完璧です！[p]
今回の原因は、先輩の、ミスです！ 報告書には、『先輩が、パッチを当て忘れた。全責任は、先輩にある』と、書きましょう！[p]
#先輩
俺の、責任……[p]
;（会議室の外から）
#同期
ちょっと待て！ それは、ひでェだろ！[p]
#おまえ
…………[p]
[eval exp="f.terms['AIの答えの確認'] = 'AIは、自信満々にまちがえることがある。使う前に、人が正しいか確かめる'; f.toast = '用語図鑑に「AIの答えの確認」を記録した'"]
[call storage="system/toast.ks"]

;Q5 AI提案の見極め（報告書）／2択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;選択肢2（f.ai_ok＋1）
;※第3章3日目のQ6（報告書）と同じ「報告書の見極め」。今回は、主人公が、迷わず、責めない書き方を選べる
#
【Q5】[r]
AIが作った報告書の案を、どう扱う？
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="そのまま、採用する"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="個人を責める書き方をやめて、事実と、再発防止策を、中心に書き直す"  target="*Q5_ok"  ]
[s]

*Q5_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.ai_ok += 1"]
#
【正解！】[l][r]
#おまえ
責めるための、報告書じゃない。次に、同じことを、起こさないための、報告書だ[p]
#リーダー
その通りだね。7月に、君が学んだことだ[p]
@jump target="*Q5_end"

*Q5_ng
[cm]
[eval exp="f.wrong_today.push('AIの答えの確認')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
待って。責任の押し付けは、再発防止には、ならないよ[p]
#先輩
新人、気持ちはうれしいが、ちゃんと書き直そうぜ！[p]
@jump target="*Q5_end"

*Q5_end

;――学ぶ：再発防止――
#先輩
だれか一人のせいにしても、次の試合には、勝てねえ！ 仕組みで防ぐんだ！[p]
[eval exp="f.terms['再発防止'] = '同じ障害を二度と起こさないための対策。だれかを責めるのではなく、仕組みや手順を作る'; f.toast = '用語図鑑に「再発防止」を記録した'"]
[call storage="system/toast.ks"]

;Q6 再発防止／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q6】[r]
パッチの、当て忘れを、二度と、起こさないために、まず、取り組むべきことは？
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="反省文を、100枚書く"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="担当者を、叱る"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="適用状況を、確認できる仕組みや、手順を、作る"  target="*Q6_ok"  ]
[s]

*Q6_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#リーダー
仕組みで、防ぐんだ。人は、忘れるものだからね[p]
@jump target="*Q6_end"

*Q6_ng
[cm]
[eval exp="f.wrong_today.push('再発防止')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
人を責めても、再発は防げないよ。仕組みを、作ろう[p]
@jump target="*Q6_end"

*Q6_end
[call storage="system/ticket.ks" target="*close"]

;[場面：振り返りの、終わり]

#社長
……以上だ[p]
#おまえ
ありがとうございました[p]
#社長
新人[p]
#おまえ
はい[p]
#社長
いいか、よく聞け……[p]
よく、やった[p]
;（初めて、続きがあった）
#おまえ
えっ[p]
#社長
聞こえなかったなら、もう言わないぜ[p]
#おまえ
聞こえました！ ありがとうございます！[p]
#
社長は、静かに一回転して、去っていった。[p]
#先輩
社長が、褒めたっス！ 全力で、褒めたぜ！[p]
;（ツッコミ）
#おまえ
全力で、ってつけないでください[p]
;※社長が、初めて「いいか、よく聞け」の続きを言う。主人公を、素直に褒める

;=========================================
; 【日報】今日やったことをまとめて、提出する
;=========================================
[eval exp="f.hud_time = '17:30'; f.hud_place = '日報'"]
[call storage="system/hud.ks"]
[call storage="system/nippo.ks"]
[if exp="f.day_rate >= 0.8"]
#リーダー
一晩、よく守ったね。今日の報告も、完ぺきだったよ[p]
[elsif exp="f.day_rate >= 0.5"]
#先輩
徹夜明けで、ここまでやれりゃ、上出来だ！ 今日は、早く寝ろ！[p]
[else]
#リーダー
今日は、寝不足だったからね。見直しは、明日でいいよ。まず、寝よう[p]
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
長い、夜勤明けの一日が、終わった。[p]
窓の外は、夕焼け空だ。[p]

;[選択肢：終業後（信頼度）]
;選択肢1：同期の信頼度＋1
;選択肢2：先輩の信頼度＋1
;選択肢3：リーダーの信頼度＋1
;選択肢4：営業の信頼度＋1
#
今日の夕方、誰と過ごす？
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="24"  x="290"  width="700"  y="120"  text="同期と、帰りに、一緒に、ごはんを食べる"  target="*c3_1"  ]
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="24"  x="290"  width="700"  y="195"  text="先輩と、あらためて、今回の件を、振り返る"  target="*c3_2"  ]
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="24"  x="290"  width="700"  y="270"  text="リーダーに、夜の対応について、評価を聞く"  target="*c3_3"  ]
[glink  color="black"  storage="ch4_6/scene4_3.ks"  size="24"  x="290"  width="700"  y="345"  text="営業に、お客様対応の、お礼を言う"  target="*c3_4"  ]
[s]

*c3_1
[cm]
[eval exp="f.t_douki += 1"]
;◆1を選んだ場合
#同期
夜の電話、うれしかったぜ[p]
機械の話はわかんなかったけど、役に立ててよかった[p]
#おまえ
ありがとう。落ち着けたよ[p]
#同期
へへっ。次は、機械も頑張るぜ！ オデに任せろ！[p]

@jump target="*c3_end"

*c3_2
[cm]
[eval exp="f.t_senpai += 1"]
;◆2を選んだ場合
#先輩
今回は、俺の失敗だ。次は、同じ失敗はしないぜ！[p]
お前が成長して、俺は、うれしいぜ！[p]
;（ツッコミ）
#おまえ
先輩も、成長してください[p]
#先輩
言うじゃないか！[p]

@jump target="*c3_end"

*c3_3
[cm]
[eval exp="f.t_leader += 1"]
;◆3を選んだ場合
#リーダー
夜の対応、見事だったね[p]
でも、何より、すぐに報告したことが、評価できるよ[p]
判断力と、報告力。両方、伸びてるね。おkだよ[p]

@jump target="*c3_end"

*c3_4
[cm]
[eval exp="f.t_eigyo += 1"]
;◆4を選んだ場合
#営業
……礼は、いらない。仕事をしただけ[p]
……ただ、報告は、的確だった[p]
#おまえ
ありがとうございます[p]
#営業
……調子に、乗るな[p]
@jump target="*c3_end"

*c3_end

;=========================================
; 【自宅】（リザルト）
;=========================================
[call storage="system/home.ks"]

;次のファイルへ
@jump storage="ch4_6/scene4_4.ks"
