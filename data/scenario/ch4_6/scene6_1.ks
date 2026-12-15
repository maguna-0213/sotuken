;=========================================
; 第6章 1日目（1月13日）
; 「仕事の1日」の形：朝会 → チケット #0113（新年の総点検）→ 昼休み → #0114（小さな異変）→ 日報 → 終業後 → お金のイベント → 自宅
; この日の問題：SQLインジェクション・アカウントの棚卸し・感染したときの初動・予兆・AIの答えの確認・エスカレーション
;   右上に「今の状況」（system/hud.ks）、チケットは system/ticket.ks、タスクは system/task.ks、日報は system/nippo.ks
;=========================================

*start
[cm]
[clearfix]
[start_keyconfig]
;章セレクトで、この章を選べるようにする
[eval exp="sf.reach_ch6 = true"]

;章の始まり：章ごとの判定のために、問題の数を数え直す
[eval exp="f.term_q = 0; f.term_ok = 0"]
[eval exp="f.tr_chapter = '第6章'; f.tr_title = 'サーバが落ちても、俺たちは落ちない'; f.tr_date = '1月13日'; f.tr_skip = '～ 年が明けて ～'"]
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
第5章が終わって、年が、明けた。[p]
1月。吐く息が、白い。[p]

;[bg storage="（会社の前（朝））" time="500"]
;[場面：会社の前（冬）]
[bg storage="bg_company_front_winter.gif" time="500"]

第6章 1日目。1年前の、あの日と、同じ、自動ドアの前に、立っている。[p]
#おまえ
（1年前は、ここで、同期が、挟まれた）[p]
#同期
あけましておめでとう！ 今年も、よろしくな！[p]
#おまえ
あけましておめでとう。……あれ、同期、ドアは？[p]
#同期
見ろよ。今日は、もう通ったぜ！[p]
#おまえ
えっ、本当に[p]
#同期
1年かけて、ドアを、克服したぜ！[p]
;（ツッコミ）
#おまえ
ドアを、克服するのに、1年かかったのか[p]
#同期
オデにとっては、大きな一歩なんだよ[p]
#おまえ
それは、そうだけど[p]

;[場面：オフィスの中。先輩が、書き初めを、見せる]
[bg storage="bg_office_winter.gif" time="500"]

#先輩
見ろ、新人！ 今年の目標だぜ！[p]
;[画面：大きな筆文字で『全力』と、書かれた紙]
#おまえ
去年も、同じでしたよね[p]
#先輩
今年は、金色だぜ！[p]
;（ツッコミ）
#おまえ
見た目の違い、だけ[p]
#リーダー
おやおや、素敵だね。俺は、『備え』と書いたよ[p]
#営業
……『報告』[p]
#同期
オデは、『ドア』って書いたぜ！[p]
;（ツッコミ）
#おまえ
それ、目標なの[p]

;[場面：社長が、入ってくる]

#社長
ふっ……全員、聞け[p]
いいか、よく聞け……今年が、勝負の年だ[p]
3月に、1年の総決算を、行うぜ[p]
#おまえ
評価面談、ですね[p]
#社長
そうだ。新人。お前の、1年の成果を、見せてもらう[p]
#おまえ
……はい[p]
#社長
それまで、気を抜くなよ……[p]
#先輩
承知しましたっス、社長！[p]
#社長
いいか、よく聞け……[p]
#先輩
……はいっス[p]

;[選択肢：1回目（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：リーダーの信頼度＋1
;選択肢3：営業の信頼度＋1
;選択肢4：同期の信頼度＋1
;※どれを選んでも、次の場面につながる
#
新年の、あいさつを、誰に、しに行く？
;選択肢のボタンの間かくがそろっていなかったので、横に広げて1行にし、縦の間かくを75にそろえた
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="24"  x="60"  width="1040"  y="120"  text="先輩に、「今年も、よろしくお願いします」と、挨拶する"  target="*c1_1"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="24"  x="60"  width="1040"  y="195"  text="リーダーに、「今年も、ご指導を、お願いします」と、挨拶する"  target="*c1_2"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="24"  x="60"  width="1040"  y="270"  text="営業に、「今年も、お世話になります」と、挨拶する"  target="*c1_3"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="24"  x="60"  width="1040"  y="345"  text="同期に、「今年は、ドアに、勝とう」と、声をかける"  target="*c1_4"  ]
[s]

*c1_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
おう、今年もよろしくだぜ！ 今年は、金色の全力で行くぞ！[p]
#おまえ
（色の違いは、気持ちの違いらしい）[p]
@jump target="*c1_end"

*c1_2
[cm]
[eval exp="f.t_leader += 1"]
;◆2を選んだ場合
#リーダー
こちらこそ、今年もよろしくね。お年玉は、魚肉ソーセージでいいかな[p]
#おまえ
（いらない、とは言えなかった）[p]
@jump target="*c1_end"

*c1_3
[cm]
[eval exp="f.t_eigyo += 1"]
;◆3を選んだ場合
#営業
……今年も。……報告、頼む[p]
#おまえ
（新年の挨拶まで、報告の話だ）[p]
@jump target="*c1_end"

*c1_4
[cm]
[eval exp="f.t_douki += 1"]
;◆4を選んだ場合
#同期
おう！ 今年こそ、ドアに全勝してやるぜ！ ウオォォォッ！[p]
#おまえ
（新年早々、叫んでいる）[p]
;→ 次の場面へ
@jump target="*c1_end"

*c1_end

;――朝会：引き継ぎと、今日のチケット――
[eval exp="f.hud_time = '9:00'; f.hud_place = '朝会'"]
[call storage="system/hud.ks"]
#リーダー
あけましておめでとう。今年最初の朝会だね[p]
引き継ぎは「サーバの応答が、ほんの少しだけ遅い」。今日のお仕事は2件だよ[p]
[eval exp="f.tk_total = 2"]
;=========================================
; 【業務前半】（問題5問）総合復習①：IT基礎・セキュリティ
;=========================================
[eval exp="f.correct_am = 0"]
[eval exp="f.hud_time = '9:30'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
#先輩
新年最初のゲートだ！ ビシッと、かざして入るぜ！[p]
;タスク：新年最初の社員証をかざす
[eval exp="f.task_type = 'card'; f.task_who = 'senpai'"]
[call storage="system/task.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：研修室。先輩とリーダーが、並んで、講師]
[bg storage="bg_training_room.gif" time="500"]

#先輩
今日は、1年の総復習の、第1弾だぜ！[p]
#リーダー
入社してから学んだことを、振り返ろうね[p]
[eval exp="f.tk_no = '#0113'; f.tk_from = 'リーダー'; f.tk_title = '新年の総点検（1年分のおさらい）'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：SQLインジェクション――
#先輩
新年一発目は、総点検だ！ まずは、Webの問い合わせフォームからだぜ！[p]
#リーダー
入力欄は、攻撃の入り口になることがあるんだ。データベースに命令する言葉、「SQL」を混ぜてくる手口があってね[p]
[eval exp="f.terms['SQLインジェクション'] = 'Webの入力欄に、悪意のあるSQL文を入力して、データベースのデータを不正に取り出したり、書き換えたりする攻撃'; f.toast = '用語図鑑に「SQLインジェクション」を記録した'"]
[call storage="system/toast.ks"]

;Q1 SQLインジェクション／4択（新しく作った問題）
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q1】[r]
SQLインジェクションの説明として、適切なものはどれか。
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="大量のアクセスを送りつけて、Webサーバを停止させる。"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="Webアプリケーションの入力欄に、悪意のあるSQL文を入力して、データベースのデータを不正に取り出したり、書き換えたりする。"  target="*Q1_ok"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="22"  x="60"  width="1040"  y="290"  text="パスワードになりそうな文字の組み合わせを、片っ端から試す。"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="22"  x="60"  width="1040"  y="358"  text="本物そっくりの、にせのWebサイトに誘導して、個人情報を入力させる。"  target="*Q1_ng"  ]
[s]

*Q1_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
そうだ！ 入力欄から、データベースに直接、反則の命令をねじこむ手口だぜ！[p]
#
【解説】SQLインジェクションは、Webアプリケーションの入力欄などに、悪意のあるSQL文を入力して、データベースのデータを不正に取り出したり、書き換えたり、消したりする攻撃。[p]
対策として、入力された値をチェックすることや、入力値を命令として扱わない仕組み（プレースホルダ）を使うことがある。選択肢のほかの3つは、DoS攻撃、総当たり攻撃、フィッシング。[p]
@jump target="*Q1_end"

*Q1_ng
[cm]
[eval exp="f.wrong_today.push('SQLインジェクション')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
それは、別の攻撃だね。SQLは、データベースに命令する言葉。それを入力欄に混ぜて、悪さをするんだ[p]
#
【解説】SQLインジェクションは、Webアプリケーションの入力欄などに、悪意のあるSQL文を入力して、データベースのデータを不正に取り出したり、書き換えたり、消したりする攻撃。[p]
対策として、入力された値をチェックすることや、入力値を命令として扱わない仕組み（プレースホルダ）を使うことがある。選択肢のほかの3つは、DoS攻撃、総当たり攻撃、フィッシング。[p]
@jump target="*Q1_end"

*Q1_end

;――学ぶ：アカウントの棚卸し――
#リーダー
次は、IDの点検。去年やめた人や、異動した人のIDが、そのまま残っていないか見るよ[p]
[eval exp="f.terms['アカウントの棚卸し'] = 'IDと権限の一覧を定期的に見直して、使われていないIDや不要な権限を削除すること'; f.toast = '用語図鑑に「アカウントの棚卸し」を記録した'"]
[call storage="system/toast.ks"]

;Q2 アカウントの棚卸し／4択（新しく作った問題）
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q2】[r]
社内システムの利用者IDの管理として、最も適切なものはどれか。
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="退職した人のIDは、また使うかもしれないので、そのまま残しておく。"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="異動した人のIDには、前の部署の権限も、そのまま残しておく。"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="定期的にIDと権限の一覧を見直し、使われていないIDや不要な権限を削除する。"  target="*Q2_ok"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="22"  x="60"  width="1040"  y="324"  text="管理を楽にするため、複数の担当者で、1つのIDを共有する。"  target="*Q2_ng"  ]
[s]

*Q2_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#リーダー
正解。定期的な「棚卸し」だね。使わないIDは、ドアの合いかぎと同じ。放っておくと危ないんだ[p]
#
【解説】使われていないIDや、不要になった権限が残っていると、不正アクセスに悪用されるおそれがある。退職や異動のときにすぐ削除・変更し、さらに定期的に一覧を見直して（棚卸し）、不要なものを削除する。[p]
IDの共有は、だれが操作したか分からなくなるので行わない。[p]
@jump target="*Q2_end"

*Q2_ng
[cm]
[eval exp="f.wrong_today.push('アカウントの棚卸し')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
使われていないIDや権限は、だれかに悪用されるかもしれないんだ。定期的に見直して、消していこうね[p]
#
【解説】使われていないIDや、不要になった権限が残っていると、不正アクセスに悪用されるおそれがある。退職や異動のときにすぐ削除・変更し、さらに定期的に一覧を見直して（棚卸し）、不要なものを削除する。[p]
IDの共有は、だれが操作したか分からなくなるので行わない。[p]
@jump target="*Q2_end"

*Q2_end

;――学ぶ：感染したときの初動――
#リーダー
ウイルスに感染したかもって思ったら、一番最初にやることは、覚えてるかな[p]
#先輩
火事のときは、まず燃え広がらないようにするだろ！ ネットから、切り離すんだ！[p]
[eval exp="f.terms['感染したときの初動'] = 'ウイルス感染が疑われたら、まずパソコンをネットワークから切り離して、管理者に連絡する'; f.toast = '用語図鑑に「感染したときの初動」を記録した'"]
[call storage="system/toast.ks"]

;Q3 不審なメール（総合）／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
[font size="25"]
#
【Q3】[r]
企業内において、不審な相手から届いた電子メールの添付ファイルを誤って開いてしまったところ、使用していたPCがウイルス感染を強く疑う挙動を示した。このPCの使用者がまず最初に取るべき行動として、適切なものはどれか。
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="ウイルス定義ファイルを最新にし、ウイルスの検査と駆除を行う。"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="その電子メールを削除し、PCを再起動する。"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="ネットワークからPCを切り離してシステム管理者に連絡する。"  target="*Q3_ok"  ]
[s]

*Q3_ok
[cm]
[resetfont]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
入社した月から、一貫してるな！[p]
#
【解説】感染が疑われたら、まずネットワークから切り離して、被害を広げない。そのうえで、システム管理者に連絡する。自分で駆除や再起動をして、様子を見るのは危ない。[p]
@jump target="*Q3_end"

*Q3_ng
[cm]
[eval exp="f.wrong_today.push('感染したときの初動')"]
[resetfont]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
感染したかも、と思ったら、まず切り離せ！ 1年間、言い続けてるぜ！[p]
#
【解説】感染が疑われたら、まずネットワークから切り離して、被害を広げない。そのうえで、システム管理者に連絡する。自分で駆除や再起動をして、様子を見るのは危ない。[p]
@jump target="*Q3_end"

*Q3_end
[call storage="system/ticket.ks" target="*close"]

;[場面：業務前半の終わり]

#先輩
前半は、ここまで！ ハーフタイムだぜ！[p]
#リーダー
今年も、よろしくね、新人さん[p]
#おまえ
はい[p]

;=========================================
; 【昼休み】（先輩の評価）
;=========================================
[eval exp="f.hud_time = '12:00'; f.hud_place = '昼休み'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_easygoing.mp3" restart="false"]

;[場面：休憩スペース（冬）]
[bg storage="bg_break_space_winter.gif" time="500"]

#先輩
前半の成績、見せてみろ！[p]

;▼分岐（午前の正解数 f.correct_am で切り替え）
[if exp="f.correct_am >= 3"]
;◆3問とも正解のとき
#先輩
1年の成果が、出てるな！ 立派だぜ！[p]

[elsif exp="f.correct_am >= 2"]
;◆2問正解のとき
#先輩
いい調子だぜ！ 後半も、頑張れ！[p]

[else]
;◆1問以下のとき
#先輩
ドンマイだ！ 1年分の復習は、範囲が広いからな！ 後半に、取り返すぞ！[p]
[endif]

;[場面：同期との会話（ツッコミ＝疑う癖に気づく）]

#同期
なあ、1つ、聞いてもいいか？[p]
#おまえ
どうしたの[p]
#同期
最近お前、何でも疑うよな[p]
#おまえ
えっ[p]
#同期
AIが何か言うと、すぐ『本当に？』って[p]
メールが来ると、すぐ『これ、怪しくない？』って[p]
#おまえ
……確かに[p]
#同期
前は、ただのツッコミ役だったのによ[p]
#おまえ
……そうか[p]
（ツッコミを入れる癖が、いつの間にか、疑って確かめる癖に、なってたんだ）[p]

;[選択肢：2回目（同期への返事・信頼度）]
;選択肢1：同期の信頼度＋2
;選択肢2：同期の信頼度＋1
;選択肢3：同期の信頼度＋1
;※どれを選んでも、同期の信頼度は、上がる。反応が、変わる（変数を入れる段階で追加する）
#
同期に、何と、答える？
;選択肢のボタンの間かくがそろっていなかったので、横に広げて1行にし、縦の間かくを75にそろえた
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="24"  x="60"  width="1040"  y="120"  text="「疑うのは、確かめるためなんだ。1年前の、失敗で、学んだ」"  target="*c2_1"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="24"  x="60"  width="1040"  y="195"  text="「そう？ 自分では、気づかなかった」"  target="*c2_2"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="24"  x="60"  width="1040"  y="270"  text="「疑ってるんじゃなくて、ツッコミだよ」と、はぐらかす"  target="*c2_3"  ]
[s]

*c2_1
[cm]
[eval exp="f.t_douki += 2"]
;◆1を選んだ場合
#同期
そっか。それが、お前の強みだな[p]
疑うのは、悪いことじゃねェよ。守るためだもんな[p]
#おまえ
……ありがとう[p]

@jump target="*c2_end"

*c2_2
[cm]
[eval exp="f.t_douki += 1"]
;◆2を選んだ場合
#同期
でも、それは、いいことだと思うぜ[p]
確認するやつがいると、みんな、安心するからな[p]
#おまえ
……そうなんだ[p]

@jump target="*c2_end"

*c2_3
[cm]
[eval exp="f.t_douki += 1"]
;◆3を選んだ場合
#同期
へへっ。ツッコミでも、疑うのでも、どっちでもいいぜ[p]
お前のツッコミは、みんなを、守ってるからな[p]
#おまえ
（……なんだか、照れくさい）[p]
;※第1章1日目の「ツッコミ」が、「武器」に変わったことを、描く場面
@jump target="*c2_end"

*c2_end
#同期
今年もよろしくな！ コーヒー係！[p]
;タスク：同期のために、コーヒーを入れる
[eval exp="f.task_type = 'coffee'; f.task_who = 'douki'"]
[call storage="system/task.ks"]

;=========================================
; 【業務後半】（問題5問）予兆と、小さな異変
;=========================================
[eval exp="f.hud_time = '13:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：午後・監視画面の前]
[bg storage="bg_monitor.gif" time="500"]

#
午後は、穏やかな時間が、流れていた。[p]
#おまえ
今日は、当番じゃ、ないけど、ちょっと、画面を見ておこう[p]
#同期
勉強熱心だな[p]
#おまえ
習慣に、なってきた[p]

;[場面：監視画面に、小さな、異変]

ん？[p]
ディスクの、読み書きの時間が、少し、長くなってる[p]
エラーログも、ほんの少しだけ、増えてる[p]
でも、アラートは、鳴ってない[p]
#同期
どうした？[p]
#おまえ
何でも、ない。……たぶん[p]
#同期
たぶん、はやめろって。前にも言ったろ[p]
#おまえ
……そうだね。もう少し、見てみる[p]
[eval exp="f.tk_no = '#0114'; f.tk_from = '監視システム'; f.tk_title = 'サーバの応答が、少しずつ遅くなっている'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：予兆――
#リーダー
大きな障害の前には、小さな「いつもとちがう」が、出てることが多いんだ[p]
アラートが鳴らなくても、気づいたら、メモして、みんなに知らせてね[p]
[eval exp="f.terms['予兆'] = '障害の前ぶれ。アラートが鳴っていなくても、いつもと少しちがう動きは、メモして共有する'; f.toast = '用語図鑑に「予兆」を記録した'"]
[call storage="system/toast.ks"]

;Q4 予兆の扱い／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q4】[r]
アラートは鳴っていないが、普段と、少し違う動きが、見られる。どうする？
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="自分で、勝手に、設定を変える"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="気のせいだと思って、放置する"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="状況をメモして、先輩やリーダーに、共有する"  target="*Q4_ok"  ]
[s]

*Q4_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#おまえ
そうだ。小さな異変こそ、報告だ[p]
#
【解説】小さな異変は、大きな障害の予兆かもしれない。早めに、共有して、記録を残す。[p]
@jump target="*Q4_end"

*Q4_ng
[cm]
[eval exp="f.wrong_today.push('予兆')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#おまえ
（1年前なら、放置していたかも。でも、今は違う）[p]
#
【解説】小さな異変は、大きな障害の予兆かもしれない。早めに、共有して、記録を残す。[p]
@jump target="*Q4_end"

*Q4_end
#リーダー
ディスクのグラフを、しばらく見張ってくれる？ 急に増えたら、すぐ教えてね[p]
;タスク：監視のグラフが、赤い線を超えた瞬間に知らせる（12/14 に、ログ探しから入れかえ）
[eval exp="f.task_type = 'graph'; f.task_who = 'leader'"]
[call storage="system/task.ks"]
;[場面：パソコンの画面に、AIが、現れる]

#AI
こんにちは！ 今年も、よろしくお願いします！ ……私の、正確さは、80%です[p]
#おまえ
今年は、控えめだな[p]
#AI
そのディスクの数値、気になりますか？ 大丈夫です！[p]
その程度の変動は、正常の範囲です！ 100%、問題ありません！[p]
放置しても、まったく、問題ないでしょう！[p]
#同期
そう言ってるぜ？[p]
#おまえ
…………[p]
（……本当に？）[p]
（1年前の、俺なら、そのまま受け入れていた）[p]
（でも、今は、違う）[p]
[eval exp="f.terms['AIの答えの確認'] = 'AIは、自信満々にまちがえることがある。使う前に、人が正しいか確かめる'; f.toast = '用語図鑑に「AIの答えの確認」を記録した'"]
[call storage="system/toast.ks"]

;Q5 AI提案の見極め（検証イベント）／2択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;選択肢2（f.ai_ok＋1）
;※不正解でも、リーダーが、止めてくれる（その場面で、画面を一緒に見る）。ただし、f.ai_ok は、増えない
;（という判断を、どう扱う？）
#AIの
問題ない[p]
[font size="25"]
#
【Q5】[r]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="そのまま、信じて、放置する"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="数値の変化の、原因を、自分で確認して、共有する"  target="*Q5_ok"  ]
[s]

*Q5_ok
[cm]
[resetfont]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.ai_ok += 1"]
#
【正解！】[l][r]
#おまえ
念のため、過去の、数値と、比べてみよう[p]
……やっぱり、先週から、少しずつ、悪くなってる[p]
@jump target="*Q5_end"

*Q5_ng
[cm]
[eval exp="f.wrong_today.push('AIの答えの確認')"]
[resetfont]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
待って、新人さん。念のため、一緒に確認しようか[p]
#おまえ
……はい。確認します[p]
@jump target="*Q5_end"

*Q5_end

;[場面：リーダーに、共有する]

#おまえ
リーダー、少し、気になる数値が、あります[p]
#リーダー
どれ？[p]
#おまえ
ディスクの、読み書きの時間が、少しずつ、長くなっています[p]
#リーダー
……確かに。先週より、悪化してるね[p]
新人さん、よく気づいたね[p]
#おまえ
たまたま、画面を、見ていて[p]
#リーダー
たまたまじゃないよ。習慣に、なってるんだ[p]
念のため、ストレージの状態を、詳しく調べよう。……あ、大事な話だから、保存しとく？[p]
#おまえ
はい[p]

;――学ぶ：エスカレーション――
#先輩
原因が分からないときは、一人でかかえこむな！ どうするんだった？[p]
[eval exp="f.terms['エスカレーション'] = '自分では判断できないことを、上の人に伝えて、判断をあおぐこと'; f.toast = '用語図鑑に「エスカレーション」を記録した'"]
[call storage="system/toast.ks"]

;Q6 エスカレーション（総合）／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q6】[r]
小さな異変を見つけて、原因が、わからない。どうする？
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="自分だけで、調べ続ける"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="上位者に、状況を伝えて、一緒に、確認する"  target="*Q6_ok"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="朝まで、放置する"  target="*Q6_ng"  ]
[s]

*Q6_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#リーダー
その判断が、一番大事だね[p]
@jump target="*Q6_end"

*Q6_ng
[cm]
[eval exp="f.wrong_today.push('エスカレーション')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
一人で抱えない。秋に、学んだよね[p]
@jump target="*Q6_end"

*Q6_end
[call storage="system/ticket.ks" target="*hold"]

;[場面：リーダーが、静かに、言う]

#リーダー
……念のため、今日のうちに、最新のバックアップを、取っておこう[p]
#先輩
備えは、全力で、だぜ！[p]
#おまえ
はい[p]
;※大規模障害（2日目）に備えた、バックアップが、ここで、取られる（伏線）

;[場面：業務後半の終わり]

#リーダー
今日は、ここまでにしよう[p]
でも、明日も、数値の変化には、注意してね[p]
#おまえ
はい[p]
#先輩
何も起きなければ、いいがな！[p]
;（ツッコミ）
#おまえ
それ、フラグです[p]

;=========================================
; 【日報】今日やったことをまとめて、提出する
;=========================================
[eval exp="f.hud_time = '17:30'; f.hud_place = '日報'"]
[call storage="system/hud.ks"]
[call storage="system/nippo.ks"]
[if exp="f.day_rate >= 0.8"]
#リーダー
1年分のおさらい、ばっちりだね。……さっきの「少し遅い」の件、明日も見ておこうか[p]
[elsif exp="f.day_rate >= 0.5"]
#先輩
新年から、いいスタートだ！ ……あの異変は、気になるけどな[p]
[else]
#リーダー
1年分は、たくさんあるからね。机で、ゆっくり見直そう[p]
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
1月の、夕方。外は、もう、暗い。[p]

;[選択肢：終業後（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：同期の信頼度＋1
;選択肢3：リーダーの信頼度＋1
;選択肢4：営業の信頼度＋1
#
今日の夕方、誰と過ごす？
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="24"  x="290"  width="700"  y="120"  text="先輩と、新年の目標について、語り合う"  target="*c3_1"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="24"  x="290"  width="700"  y="195"  text="同期と、1年を、振り返る"  target="*c3_2"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="24"  x="290"  width="700"  y="270"  text="リーダーと、バックアップの確認を、続ける"  target="*c3_3"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="24"  x="290"  width="700"  y="345"  text="営業に、年始の、お客様対応について、聞く"  target="*c3_4"  ]
[s]

*c3_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
今年の目標は、『全力』だぜ！[p]
#おまえ
去年と、同じですよね[p]
#先輩
だが、金色だぜ！[p]
;（ツッコミ）
#おまえ
そこは、変わってますね[p]

@jump target="*c3_end"

*c3_2
[cm]
[eval exp="f.t_douki += 1"]
;◆2を選んだ場合
#同期
1年前は、ドアに挟まれて、泣きそうだったよな[p]
#おまえ
今は、挟まれない[p]
#同期
お前のおかげで、機械が、少し怖くなくなったぜ[p]
#おまえ
僕も、同期がいたから、続けられた[p]

@jump target="*c3_end"

*c3_3
[cm]
[eval exp="f.t_leader += 1"]
;◆3を選んだ場合
#リーダー
バックアップの、リストアも、確認しようね[p]
備えは、取るだけじゃなく、戻せること、だよね[p]
#おまえ
はい。去年、教わりました[p]
#リーダー
その通り。ちゃんと、身についてるね。おkだよ[p]

@jump target="*c3_end"

*c3_4
[cm]
[eval exp="f.t_eigyo += 1"]
;◆4を選んだ場合
#営業
……年始は、客からの問い合わせが、増える[p]
……そこの。対応力に、期待してる[p]
#おまえ
ありがとうございます[p]
#営業
……期待。褒めてない[p]
#おまえ
わかってます[p]
@jump target="*c3_end"

*c3_end

;=========================================
; 【自宅】（リザルト）
;=========================================
;お金のイベント（第6章）：当選詐欺
[call storage="system/hud.ks" target="*hide"]
[bg storage="bg_home_night.gif" time="500"]
#
家に帰ると、知らないアドレスから、メールが届いていた。[p]
#スマホ
【おめでとうございます】新春キャンペーンで、10万円が当選しました！ 受け取りには、手数料5,000円分のギフトカード番号を送ってください。[p]
#おまえ
（10万円……！ ……でも、応募した覚えは、ない）[p]
#
どうする？
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="24"  x="290"  width="700"  y="150"  text="5,000円なら安い。番号を送る"  target="*scam_pay"  ]
[glink  color="black"  storage="ch4_6/scene6_1.ks"  size="24"  x="290"  width="700"  y="230"  text="応募していないので、無視する"  target="*scam_close"  ]
[s]

*scam_pay
[cm]
#
ギフトカードの番号を送った。……10万円は、いつまでたっても、届かなかった。[p]
[playse storage="se_wrong.mp3"]
[eval exp="f.money = Math.max(0, f.money - 5000); f.wrong_today.push('当選詐欺'); f.toast = '所持金が 5,000円 減った……'"]
[call storage="system/toast.ks"]
#おまえ
（応募してないのに、当たるわけがない。……1年たっても、だまされるときは、だまされる）[p]
@jump target="*scam_end"

*scam_close
[cm]
#おまえ
（応募していないのに、当たるわけがない。お金を先に払わせるのは、詐欺の決まり手だ）[p]
[playse storage="se_correct.mp3"]
[eval exp="f.toast = '当選詐欺を、見抜いた！'"]
[call storage="system/toast.ks"]

*scam_end
[eval exp="f.terms['当選詐欺'] = '「当選しました」と言って、受け取りの手数料などを先に払わせる手口。応募していないものは、当たらない'"]
[call storage="system/home.ks"]

;次のファイルへ
@jump storage="ch4_6/scene6_2.ks"
