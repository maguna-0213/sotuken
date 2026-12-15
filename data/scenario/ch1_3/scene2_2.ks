;=========================================
; 第2章 2日目（5月12日）
; 「仕事の1日」の形：朝会 → チケット #0518（データベース）→ 昼休み → 監視当番：#0519（ディスクのアラート）→ 日報 → 終業後 → 自宅
; この日の問題：DBMS・SQL・主キー・ディスク使用率・エスカレーション・フルバックアップと増分バックアップ
;   右上に「今の状況」（system/hud.ks）、チケットは system/ticket.ks、タスクは system/task.ks、日報は system/nippo.ks
;=========================================

*start
[cm]
[clearfix]
[start_keyconfig]

;日の始まりの演出
[eval exp="f.tr_date = '5月12日'; f.tr_skip = ''"]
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
第2章 2日目。今日は、初めての監視当番だ。[p]
#同期
今朝は、胃が痛ェ……[p]
#おまえ
僕も。緊張で、朝ごはんが、喉を通らなかった[p]
#同期
オデは、メシは食ったけど、自動ドアの前で30秒止まっちまった[p]
;（ツッコミ）
#おまえ
ドアは、止まらないで[p]

;[場面：オフィスに入る]
[bg storage="bg_office.gif" time="500"]
;[場面：先輩が登場]

#先輩
おはよう！ 今日は、デビュー戦だぜ！ 俺がずっと隣にいる！[p]
#おまえ
隣にいてくれるのは、ありがたいです[p]
#先輩
ただし、声がでかいのは、勘弁してくれよな！[p]
#おまえ
自覚、あったんですね[p]

;[場面：リーダーが、監視当番のルールを説明]

#リーダー
当番のルールは、3つだよ[p]
1つ目、慌てない。2つ目、一人で抱えない。3つ目、必ず記録を残す[p]
#おまえ
慌てない、抱えない、記録する[p]
#リーダー
そう。それさえ守れば、おkだね[p]

;[選択肢：1回目（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：リーダーの信頼度＋1
;※どちらを選んでも、次の場面につながる
#
当番の前に、何をしておく？
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="24"  x="290"  width="700"  y="120"  text="先輩に、昨日の画面の見方を、もう一度確認する"  target="*c1_1"  ]
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="24"  x="290"  width="700"  y="195"  text="リーダーに、連絡先と、報告のルールを確認する"  target="*c1_2"  ]
[s]

*c1_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
いい心がけだぜ！ 試合前のミーティングは、大事だからな！[p]
#おまえ
（ミーティングの声も、大きい）[p]
@jump target="*c1_end"

*c1_2
[cm]
[eval exp="f.t_leader += 1"]
;◆2を選んだ場合
#リーダー
連絡先はこれ。迷ったら、夜中でも電話していいよ。……あ、大事な話の前に、ここで保存しとく？[p]
#おまえ
（何を保存するんだろう）[p]
;→ 次の場面へ
@jump target="*c1_end"

*c1_end

;――朝会：引き継ぎと、今日のチケット――
[eval exp="f.hud_time = '9:00'; f.hud_place = '朝会'"]
[call storage="system/hud.ks"]
#リーダー
朝会ね。引き継ぎは「夜中に、ディスクの警告が1回」。今は、落ち着いてるよ[p]
今日のお仕事は2件。午後から、新人は初めての監視当番だね[p]
[eval exp="f.tk_total = 2"]
;=========================================
; 【業務前半】（問題5問）データベースの基礎
;=========================================
[eval exp="f.correct_am = 0"]
[eval exp="f.hud_time = '9:30'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：監視画面の前。まだ、何も起きていない]
[bg storage="bg_monitor.gif" time="500"]

#先輩
アラートが鳴るまで、勉強だぜ！ 今日は、データベースの話をする！[p]
データベースは、チームの選手名簿だ！ 誰がどこにいるか、整理して置いておく場所だぜ！[p]
[eval exp="f.tk_no = '#0518'; f.tk_from = '経理部'; f.tk_title = '売上データを、データベースから取り出したい'"]
[call storage="system/ticket.ks" target="*in"]
#先輩
経理部からのお仕事だ！ 売上のデータが、どこにあるか知りたいってよ！[p]

;――学ぶ：DBMS――
#リーダー
会社のデータは、データベースに入ってる。それを管理するソフトが「DBMS」だよ[p]
だれが見ていいかを決めたり、壊れたら元に戻したり、何人が同時に使っても、ぐちゃぐちゃにならないようにしてくれるんだ[p]
[eval exp="f.terms['DBMS'] = 'データベースを管理するソフト。だれが見てよいか（アクセス権）・壊れたときの回復・同時に使うときの整理をしてくれる'; f.toast = '用語図鑑に「DBMS」を記録した'"]
[call storage="system/toast.ks"]

;Q1 DBMS／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q1】[r]
情報システムに関する機能a〜dのうち、DBMSに備わるものを全て挙げたものはどれか。[r]
a　アクセス権管理　　b　障害回復　　c　同時実行制御　　d　ファイアウォール
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="a、b、c"  target="*Q1_ok"  ]
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="a、d"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="b、c"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="22"  x="60"  width="1040"  y="324"  text="c、d"  target="*Q1_ng"  ]
[s]

*Q1_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
アクセス権も、障害回復も、同時実行の整理も、DBMSの仕事だ！ 名簿の管理人だな！[p]
#
【解説】DBMSは、データベースを管理するソフト。アクセス権の管理、障害からの回復、同時に使われたときの整理は、DBMSの仕事。ファイアウォールは、通信を守る別の仕組み。[p]
@jump target="*Q1_end"

*Q1_ng
[cm]
[eval exp="f.wrong_today.push('DBMS')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
データを管理する管理人が、DBMSだ！ ファイアウォールは、別のゴールキーパーだぜ！[p]
#
【解説】DBMSは、データベースを管理するソフト。アクセス権の管理、障害からの回復、同時に使われたときの整理は、DBMSの仕事。ファイアウォールは、通信を守る別の仕組み。[p]
@jump target="*Q1_end"

*Q1_end

;――学ぶ：SQL――
#先輩
データベースに命令するときは、専用の言葉を使う！ それが「SQL」だ！[p]
「売上が100万以上の客を出せ！」みたいに、作戦をデータベースに伝えるんだぜ[p]
[eval exp="f.terms['SQL'] = 'データベースに「このデータを出して」「書きかえて」と頼むための言葉'; f.toast = '用語図鑑に「SQL」を記録した'"]
[call storage="system/toast.ks"]

;Q2 SQL／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q2】[r]
関係データベースの操作を行うための言語はどれか。
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="FAQ"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="SQL"  target="*Q2_ok"  ]
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="SSL"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="22"  x="60"  width="1040"  y="324"  text="UML"  target="*Q2_ng"  ]
[s]

*Q2_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
SQLは、データベースへの作戦指示だぜ！[p]
#
【解説】SQLは、関係データベースを操作するための言語。データの検索や追加などを、命令できる。[p]
@jump target="*Q2_end"

*Q2_ng
[cm]
[eval exp="f.wrong_today.push('SQL')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
データベースに話しかける言葉が、SQLだぜ！[p]
#
【解説】SQLは、関係データベースを操作するための言語。データの検索や追加などを、命令できる。[p]
@jump target="*Q2_end"

*Q2_end
;[場面転換：同期が、赤いランプを見つけて慌てる]

#同期
なあ……黄色いランプが、点滅してるぞ[p]
#おまえ
注意のランプだ。報告しないと[p]
#先輩
どれどれ。……ああ、これはいつものやつだ。毎日この時間に、バックアップが走るんだぜ[p]
#同期
よかったァ……[p]
#先輩
ただし、見つけたのは、えらいぜ！ ナイスセーブだ！[p]
;（少し嬉しそう）
#同期
ほめられたぜ……[p]

;――学ぶ：主キー――
#リーダー
同じ名前の人が2人いたら、困るよね。だから、表には「主キー」を決めておくんだ[p]
社員番号みたいに、ぜったいに、ほかとかぶらない番号。これで1行を、ぴたっと見分けられるよ[p]
[eval exp="f.terms['主キー'] = 'データベースの表で、1行を1つに決めるための項目。社員番号のように、ほかとかぶらない'; f.toast = '用語図鑑に「主キー」を記録した'"]
[call storage="system/toast.ks"]

;Q3 主キー／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q3】[r]
関係データベースにおいて、主キーを設定する理由はどれか。
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="算術演算の対象とならないことが明確になる。"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="主キーを設定した列が検索できるようになる。"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="他の表からの参照を防止できるようになる。"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="22"  x="60"  width="1040"  y="324"  text="表中のレコードを一意に識別できるようになる。"  target="*Q3_ok"  ]
[s]

*Q3_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
背番号みたいなもんだぜ！[p]
#
【解説】主キーは、表の中のレコードを、1件ずつ見分けるための項目。重なってはいけない。[p]
@jump target="*Q3_end"

*Q3_ng
[cm]
[eval exp="f.wrong_today.push('主キー')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
同じ名前の選手がいても、背番号は、ひとつだぜ！[p]
#
【解説】主キーは、表の中のレコードを、1件ずつ見分けるための項目。重なってはいけない。[p]
@jump target="*Q3_end"

*Q3_end
#
SQLで、先月の売上を取り出して、経理部に送った。[p]
[call storage="system/ticket.ks" target="*close"]

;[場面：業務前半の終わり]

#先輩
前半は、ここまで！ ハーフタイムだ！ 後半は、本番かもしれないぜ！[p]
#おまえ
本番かもしれない、って何ですか[p]
#先輩
アラートは、いつ鳴るかわからないからな！[p]

;=========================================
; 【昼休み】（先輩の評価）
;=========================================
[eval exp="f.hud_time = '12:00'; f.hud_place = '昼休み'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_easygoing.mp3" restart="false"]

;[場面：近くの定食屋]
[bg storage="bg_diner.gif" time="500"]

#先輩
前半の成績、見せてみろ！[p]

;▼分岐（午前の正解数 f.correct_am で切り替え）
[if exp="f.correct_am >= 3"]
;◆3問とも正解のとき
#先輩
データベースの基礎は、バッチリだな！[p]
#先輩
後半の本番も、その調子でいけよ！[p]

[elsif exp="f.correct_am >= 2"]
;◆2問正解のとき
#先輩
いい調子だぜ！ 後半も、集中していくぞ！[p]

[else]
;◆1問以下のとき
#先輩
ドンマイだぜ！ データベースは、用語が多い！ 後半は、実戦で覚えるぞ！[p]
[endif]

;[場面：同期との会話]

#同期
なあ、午後にアラートが鳴ったら、どうする？[p]
#おまえ
先輩が、そばにいるし、リーダーも、いるから[p]
#同期
だよな。でも念のため、電源コードだけは踏まねェようにするぜ[p]
#おまえ
ぜひ、そうして[p]

;=========================================
; 【業務後半】（問題5問）アラート対応
;=========================================
[eval exp="f.hud_time = '13:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
;[場面：昼休みのあと、監視画面の前へ]
[bg storage="bg_monitor.gif" time="500"]
#リーダー
監視の画面に入るときは、二要素認証。スマホに届く番号を入れてね[p]
;タスク：監視画面に、認証コードでログインする
[eval exp="f.task_type = 'code'; f.task_who = 'leader'"]
[call storage="system/task.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：午後・監視画面の前]
[bg storage="bg_monitor.gif" time="500"]

#
午後3時。静かな時間が、続いていた。[p]
;[効果音：アラート音]
[playse storage="se_alarm01.mp3" buf="1" loop="true"]
[playbgm storage="bgm_emergency.mp3" restart="false"]
#先輩
来たぞ！ アラートだぜ！[p]
#おまえ
えっ、本当に鳴った[p]
#同期
赤い！ 赤いぞ！ ウオォォォッ！[p]
#先輩
落ち着け！ 落ち着くんだ！ ……俺が、落ち着いてない！[p]
;（ツッコミ）
#おまえ
先輩が、一番、慌ててます[p]

[stopse buf="1"]
;[場面：リーダー登場]

#リーダー
おやおや。はい、みんな、深呼吸[p]
まず、何のアラートか、確認しようね[p]
……ディスクの使用率が、90%を超えてるね[p]
#おまえ
ディスクが、いっぱい、ということですか[p]
#リーダー
そうだね。放っておくと、サーバが止まるかもしれないよ[p]
[eval exp="f.tk_no = '#0519'; f.tk_from = '監視システム'; f.tk_title = 'ディスク使用率 90% のアラート'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：ディスク使用率――
#先輩
ディスクは、ロッカーみたいなもんだ。満杯になったら、もう何も入らない！[p]
#リーダー
あわてて何かを消すんじゃなくて、まず「何が場所を使ってるか」を確かめて、報告してね[p]
[eval exp="f.terms['ディスク使用率'] = 'サーバの保存場所が、どれだけ使われているかの割合。いっぱいになるとサービスが止まる'; f.toast = '用語図鑑に「ディスク使用率」を記録した'"]
[call storage="system/toast.ks"]

;Q4 ディスク使用率／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;※「慌てて消す」は、第3章の失敗への伏線
#
【Q4】[r]
サーバのディスク使用率が、90%を超えた。まず何をする？
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="気にせず、様子を見る"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="何がディスクを使っているか、確認して、リーダーに報告する"  target="*Q4_ok"  ]
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="手当たり次第に、ファイルを消す"  target="*Q4_ng"  ]
[s]

*Q4_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#リーダー
そう、まず確認。慌てて消さないこと。おkだね[p]
@jump target="*Q4_end"

*Q4_ng
[cm]
[eval exp="f.wrong_today.push('ディスク使用率')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
消す前に、確認だよ。取り返しがつかなくなるからね[p]
@jump target="*Q4_end"

*Q4_end
#先輩
ログを開いて、何が起きてるか、手がかりを探すんだ！[p]
;▼お仕事の結果で変わる：きのう（scene2_1）の、ログ読みの練習をミスなしでできたか
[if exp="(f.tc || {}).log_practice === true"]
きのうの練習じゃ、ERROR の行を、一発で見つけてたな！ 本番も、その目でいけ！[p]
[elsif exp="(f.tc || {}).log_practice === false"]
きのうの練習を、思い出せ！ ほかの行は気にせず、ERROR の文字だけを、追いかけるんだぜ！[p]
[endif]
;タスク：アラートのログから、ERROR の行を探す
[eval exp="f.task_type = 'log'; f.task_who = 'senpai'"]
[call storage="system/task.ks"]

;[場面：リーダーが、落ち着いて対応]

#リーダー
原因は、ログファイルが大きくなりすぎてたみたいだね[p]
古いログを、別の場所に移して、空きを作ろう[p]
#おまえ
消さなくていいんですか[p]
#リーダー
消すのは、最後の手段。まず、移すんだよ[p]
#同期
落ち着いてる……かっこいいぜ[p]
#先輩
さすが、リーダーっス！ 見習え、新人！[p]
;（ツッコミ）
#おまえ
先輩も、見習ってください[p]

;――学ぶ：エスカレーション――
#リーダー
自分で決められないときは、上の人に、状況を伝えて判断をもらう。これを「エスカレーション」っていうよ[p]
#先輩
一人でドリブルし続けるな！ 困ったら、すぐにパスだぜ！[p]
[eval exp="f.terms['エスカレーション'] = '自分では判断できないことを、上の人に伝えて、判断をあおぐこと'; f.toast = '用語図鑑に「エスカレーション」を記録した'"]
[call storage="system/toast.ks"]

;Q5 エスカレーション／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q5】[r]
自分では判断できないアラートが出た。どうする？
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="自分で、なんとか、解決しようとする"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="黙って、無視する"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="上の人に、状況を伝えて、判断をあおぐ"  target="*Q5_ok"  ]
[s]

*Q5_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#リーダー
そう。抱え込まないのも、仕事のうちだね[p]
#
【解説】自分で判断できないときは、早めに上位者へ相談する（エスカレーション）。[p]
@jump target="*Q5_end"

*Q5_ng
[cm]
[eval exp="f.wrong_today.push('エスカレーション')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
判断できないときは、早めに相談して。これも仕事だよ[p]
#
【解説】自分で判断できないときは、早めに上位者へ相談する（エスカレーション）。[p]
@jump target="*Q5_end"

*Q5_end

;――学ぶ：フルバックアップと増分バックアップ――
#リーダー
バックアップには、全部をコピーする「フル」と、前回から変わった分だけの「増分」があるんだ[p]
戻すときは、まずフルを戻して、そのあと、増分を日付の順番に重ねていくんだよ[p]
[eval exp="f.terms['フルバックアップと増分バックアップ'] = 'フルは全部のコピー。増分は、前回からふえた分だけのコピー。戻すときは、フルのあとに増分を順番に重ねる'; f.toast = '用語図鑑に「フルバックアップと増分バックアップ」を記録した'"]
[call storage="system/toast.ks"]

;Q6 バックアップと復元／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;※リーダーの口ぐせ（第5章のバックアップの伏線）
;問題文がとても長いので、メッセージ欄を上に広げる（答えたら元に戻す）
[position layer="message0" page="fore" top="330" height="380"]
[font size="20"]
#
【Q6】[r]
毎週日曜日の業務終了後にフルバックアップファイルを取得し、月曜日〜土曜日の業務終了後には増分バックアップファイルを取得しているシステムがある。水曜日の業務中に故障が発生したので、バックアップファイルを使って火曜日の業務終了時点の状態にデータを復元することにした。データ復元に必要なバックアップファイルを全て挙げたものはどれか。ここで、増分バックアップファイルとは、前回のバックアップファイル（フルバックアップファイル又は増分バックアップファイル）の取得以降に変更されたデータだけのバックアップファイルを意味する。
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="20"  x="60"  width="1040"  y="100"  text="日曜日のフルバックアップファイル、月曜日と火曜日の増分バックアップファイル"  target="*Q6_ok"  ]
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="20"  x="60"  width="1040"  y="153"  text="日曜日のフルバックアップファイル、火曜日の増分バックアップファイル"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="20"  x="60"  width="1040"  y="206"  text="月曜日と火曜日の増分バックアップファイル"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="20"  x="60"  width="1040"  y="259"  text="火曜日の増分バックアップファイル"  target="*Q6_ng"  ]
[s]

*Q6_ok
[cm]
[resetfont]
[position layer="message0" page="fore" top="488" height="220"]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#リーダー
備えが一番、大事だね[p]
#
【解説】復元には、土台になるフルバックアップと、そのあとの増分を、順番に全部使う。日曜日のフル、月曜日の増分、火曜日の増分、の3つが必要。[p]
@jump target="*Q6_end"

*Q6_ng
[cm]
[eval exp="f.wrong_today.push('フルバックアップと増分バックアップ')"]
[resetfont]
[position layer="message0" page="fore" top="488" height="220"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
フルの土台に、増分を順番に重ねて戻すんだよ。全部、必要なんだ[p]
#
【解説】復元には、土台になるフルバックアップと、そのあとの増分を、順番に全部使う。日曜日のフル、月曜日の増分、火曜日の増分、の3つが必要。[p]
@jump target="*Q6_end"

*Q6_end
#リーダー
念のため、バックアップも取っておこう。進み具合を、見ててね[p]
;タスク：バックアップの処理を、見守る（失敗したら、やり直す）
[eval exp="f.task_type = 'update'; f.task_who = 'leader'"]
[call storage="system/task.ks"]
#リーダー
原因は、古い一時ファイルだったね。手順どおりに片付けて、このお仕事は、完了[p]
[call storage="system/ticket.ks" target="*close"]

;[場面：アラートが、収まる]

;[効果音：アラートが止まる]
[stopse buf="1"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]
#リーダー
はい、解決。みんな、よく頑張ったね[p]
#先輩
デビュー戦は、勝利だぜ！[p]
#同期
ほっとしたぜ……[p]
#おまえ
慌てなかったのは、リーダーだけでしたね[p]
#リーダー
おやおや、俺も内心はドキドキだったよ。sry[p]
#おまえ
そうは、見えませんでした。あと、謝るところじゃないです[p]
#リーダー
それが、大人の技術だね[p]

;=========================================
; 【日報】今日やったことをまとめて、提出する
;=========================================
[eval exp="f.hud_time = '17:30'; f.hud_place = '日報'"]
[call storage="system/hud.ks"]
[call storage="system/nippo.ks"]
[if exp="f.day_rate >= 0.8"]
#リーダー
初めての当番で、アラートにも落ち着いて対応できたね。おkだよ[p]
[elsif exp="f.day_rate >= 0.5"]
#先輩
初当番、完走だ！ エスカレーションの声出しは、合格だぜ！[p]
[else]
#リーダー
当番は、最初はこわいよね。分からなかった用語は、今夜、見直しておこう[p]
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
初めての監視当番が、終わった。[p]

;[選択肢：終業後（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：同期の信頼度＋1
;選択肢3：リーダーの信頼度＋1
;選択肢4：営業の信頼度＋1
#
今日の夕方、誰と過ごす？
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="24"  x="290"  width="700"  y="120"  text="先輩と、アラートの振り返りをする"  target="*c2_1"  ]
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="24"  x="290"  width="700"  y="195"  text="同期と、今日の怖かったところを、話す"  target="*c2_2"  ]
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="24"  x="290"  width="700"  y="270"  text="リーダーに、落ち着いて対応するコツを聞く"  target="*c2_3"  ]
[glink  color="black"  storage="ch1_3/scene2_2.ks"  size="24"  x="290"  width="700"  y="345"  text="営業に、お客様の件で、今日の状況を報告する"  target="*c2_4"  ]
[s]

*c2_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
デビュー戦にしては、よくやったぜ！ 俺が、ほめてやる！[p]
#おまえ
ほめる声が、大きすぎます[p]

@jump target="*c2_end"

*c2_2
[cm]
[eval exp="f.t_douki += 1"]
;◆2を選んだ場合
#同期
あのとき、頭が真っ白になったぜ[p]
#おまえ
僕も。でも、リーダーが、一番落ち着いてた[p]
#同期
オデたちも、ああなれるかな[p]

@jump target="*c2_end"

*c2_3
[cm]
[eval exp="f.t_leader += 1"]
;◆3を選んだ場合
#リーダー
コツは、準備だね。何が起きるか、前もって考えておくこと[p]
それと、慌てたときは、手を動かさず、まず深呼吸。あとは魚肉ソーセージだね[p]
#おまえ
（最後のは、たぶん関係ない。でも、落ち着いた声が安心する）[p]

@jump target="*c2_end"

*c2_4
[cm]
[eval exp="f.t_eigyo += 1"]
;◆4を選んだ場合
#営業
……アラート。鳴ったらしいな[p]
#おまえ
はい。原因は、ログが大きくなりすぎたことでした[p]
#営業
……報告が早い。それが、一番大事[p]
#おまえ
（営業さんに、また、褒められた）[p]
@jump target="*c2_end"

*c2_end

;=========================================
; 【自宅】（リザルト）
;=========================================
[call storage="system/home.ks"]

;次のファイルへ
@jump storage="ch1_3/scene2_3.ks"
