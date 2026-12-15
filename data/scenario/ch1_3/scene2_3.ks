;=========================================
; 第2章 3日目（5月13日）
; 「仕事の1日」の形：朝会 → チケット #0525（あやしい添付ファイル）→ 昼休み → AIの初登場・#0526（パッチ）→ 日報 → 終業後 → お金のイベント → 自宅
; この日の問題：ランサムウェア・フィッシング・ウイルス対策ソフト・AIの答えの確認・パッチ・ファイアウォール
;   右上に「今の状況」（system/hud.ks）、チケットは system/ticket.ks、タスクは system/task.ks、日報は system/nippo.ks
;=========================================

*start
[cm]
[clearfix]
[start_keyconfig]

;日の始まりの演出
[eval exp="f.tr_date = '5月13日'; f.tr_skip = ''"]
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
第2章 3日目。昨日の疲れが、少し残っている。[p]
#同期
昨日は、ありがとな！ リーダー、すごすぎて感動したぜ[p]
#おまえ
僕たちも、いつかああなれるかな[p]
#同期
なれるさ。電源コードを、踏まなければな！[p]
;（ツッコミ）
#おまえ
そこが、一番の課題だね[p]

;[場面：先輩が、パソコンの画面を指さす]

#先輩
見てくれ、新人！ うちのチームに、新しい相棒が加入したぜ！[p]
#おまえ
相棒、ですか[p]
#先輩
そうだ。ハイパーAIだ！ 文章を作ったり、調べものをしてくれる！[p]
#おまえ
そういえば、1日目に、少し紹介されました[p]
#先輩
今日から、本格的に使ってみろ！ ただし、鵜呑みにするなよ！ 道具は、使う人の腕次第だぜ！[p]
;※先輩の「鵜呑みにするな」は、あとの伏線。ただし、今日は、軽く触れる程度

;[場面：AIが、画面に初登場]

#AI
こんにちは！ 私は、AIです！ 何でも、お任せください！ 私の回答は、100%、正確です！[p]
;（ツッコミ）
#おまえ
100%って、自分で言ってる[p]
#同期
頼もしいけど、ちょっと怪しいぜ[p]
#先輩
そこが、いいところだぜ！[p]
#おまえ
いいところ、なんですか[p]

;[選択肢：1回目（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：同期の信頼度＋1
;※どちらを選んでも、次の場面につながる
#
今日は、まず、誰と話す？
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="24"  x="290"  width="700"  y="120"  text="先輩に、AIの使い方のコツを聞く"  target="*c1_1"  ]
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="24"  x="290"  width="700"  y="195"  text="同期と、AIの怪しさについて話す"  target="*c1_2"  ]
[s]

*c1_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
コツは、パスと同じだ！ 何をしてほしいか、はっきり伝えるんだぜ！[p]
#おまえ
（意外と、まともなアドバイスだ）[p]
@jump target="*c1_end"

*c1_2
[cm]
[eval exp="f.t_douki += 1"]
;◆2を選んだ場合
#同期
なあ、100%って言うやつ、だいたい怪しくねェか？[p]
#おまえ
（いつも「任せろ」って言う人が、それを言うんだ）[p]
;→ 次の場面へ
@jump target="*c1_end"

*c1_end

;――朝会：引き継ぎと、今日のチケット――
[eval exp="f.hud_time = '9:00'; f.hud_place = '朝会'"]
[call storage="system/hud.ks"]
#リーダー
朝会ね。引き継ぎは「営業部のパソコンが、少し重い」。気になるね[p]
今日のお仕事は2件。あと、午後に「新しい仲間」を紹介するよ[p]
[eval exp="f.tk_total = 2"]
;=========================================
; 【業務前半】（問題5問）マルウェアと情報セキュリティの基本
;=========================================
[eval exp="f.correct_am = 0"]
[eval exp="f.hud_time = '9:30'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：研修室]
[bg storage="bg_training_room.gif" time="500"]

#先輩
今日の勉強は、セキュリティだぜ！ 守りを固めるぞ！[p]
悪意のあるプログラムのことを、マルウェアという！ 相手チームの、反則プレーみたいなもんだ！[p]

[eval exp="f.tk_no = '#0525'; f.tk_from = '営業部'; f.tk_title = '「請求書.zip」を、開いちゃいました'"]
[call storage="system/ticket.ks" target="*in"]
#営業
……運用。知らない相手の「請求書.zip」。……開いた[p]
#先輩
いきなりレッドカード級だぜ！ まずは、敵を知るところからだ！[p]

;――学ぶ：ランサムウェア――
#先輩
一番タチが悪いのが「ランサムウェア」だ！ ファイルに勝手にカギをかけて、使えなくしちまう！[p]
そして「カギを開けてほしけりゃ、金を払え」って言ってくる。身代金を取る、反則プレーだぜ！[p]
[eval exp="f.terms['ランサムウェア'] = 'ファイルを勝手に暗号化して使えなくし、「元に戻してほしければ、お金を払え」と要求するウイルス'; f.toast = '用語図鑑に「ランサムウェア」を記録した'"]
[call storage="system/toast.ks"]

;Q1 ランサムウェア／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q1】[r]
ランサムウェアの説明として、適切なものはどれか。
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="20"  x="60"  width="1040"  y="100"  text="ウイルスなどを検知して、コンピュータを脅威から守り、安全性を高めるソフトウェアの総称"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="20"  x="60"  width="1040"  y="153"  text="感染すると勝手にファイルやデータの暗号化などを行って、正常にデータにアクセスできないようにし、元に戻すための代金を利用者に要求するソフトウェア"  target="*Q1_ok"  ]
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="20"  x="60"  width="1040"  y="237"  text="キーボード入力や画面出力といった入出力機能や、ディスクやメモリの管理などコンピュータシステム全体を管理するソフトウェア"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="20"  x="60"  width="1040"  y="321"  text="ローマ字から平仮名や片仮名へ変換したり、仮名から漢字へ変換するなどコンピュータでの利用者の文字入力を補助するソフトウェア"  target="*Q1_ng"  ]
[s]

*Q1_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
身代金の、ランサムだ！ 名前の通りだぜ！[p]
#
【解説】ランサムは「身代金」の意味。データを勝手に暗号化して、元に戻す代わりにお金を要求するソフトが、ランサムウェア。[p]
@jump target="*Q1_end"

*Q1_ng
[cm]
[eval exp="f.wrong_today.push('ランサムウェア')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
ランサム＝身代金だ！ 覚えやすいだろう！[p]
#
【解説】ランサムは「身代金」の意味。データを勝手に暗号化して、元に戻す代わりにお金を要求するソフトが、ランサムウェア。[p]
@jump target="*Q1_end"

*Q1_end

;――学ぶ：フィッシング――
#リーダー
1章でもやったね。本物そっくりのメールで、にせのサイトに連れて行く手口[p]
そこで、パスワードやカード番号を入れさせて、盗むんだ。これが「フィッシング」だよ[p]
[eval exp="f.terms['フィッシング'] = '本物そっくりのにせメールやサイトで、パスワードやカード番号をだまし取る手口'; f.toast = '用語図鑑に「フィッシング」を記録した'"]
[call storage="system/toast.ks"]

;Q2 フィッシング／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q2】[r]
フィッシングの説明として、最も適切なものはどれか。
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="ウイルスに感染したコンピュータを、そのウイルスの機能を利用することによってインターネットなどのネットワークを介して外部から不正に操作する。"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="22"  x="60"  width="1040"  y="222"  text="偽の電子メールを送信するなどして、受信者を架空のWebサイトや実在しているWebサイトの偽サイトに誘導し、情報を不正に取得する。"  target="*Q2_ok"  ]
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="22"  x="60"  width="1040"  y="324"  text="利用者に気づかれないようにPCにプログラムを常駐させ、ファイルのデータやPC操作の情報を不正に取得する。"  target="*Q2_ng"  ]
[s]

*Q2_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
その警戒心が、会社を守るんだぜ！[p]
#
【解説】フィッシングは、偽のメールなどで、本物そっくりの偽サイトに誘い込み、IDやパスワードなどを盗む手口。[p]
@jump target="*Q2_end"

*Q2_ng
[cm]
[eval exp="f.wrong_today.push('フィッシング')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
フィッシングは、偽のメールで、偽サイトに誘い込む手口だ！ リンクは開くなよ！[p]
#
【解説】フィッシングは、偽のメールなどで、本物そっくりの偽サイトに誘い込み、IDやパスワードなどを盗む手口。[p]
@jump target="*Q2_end"

*Q2_end
;[場面転換：同期が、スマートフォンを見せる]

#同期
なあ、これ、本物かな。『当選しました』ってメールが来たんだけどよ[p]
#おまえ
それ、絶対に、怪しい[p]
#同期
でも、当たったって書いてあるぜ？[p]
#おまえ
当たった覚えが、ないなら、詐欺だよ[p]
#同期
そっか……危なかったぜ[p]
#先輩
いい判断だぜ！ 同期も、成長してるな！[p]
;※第1章Q9（不審なメール）の復習を、会話で自然に入れる

;――学ぶ：ウイルス対策ソフト――
#リーダー
ウイルス対策ソフトは、USBメモリやメールから入ってくるウイルスも、ちゃんと見つけるよ[p]
ただ、新しいウイルスは毎日生まれるから、「定義ファイル」っていう手配書を、いつも最新にしておくのが大事なんだ[p]
[eval exp="f.terms['ウイルス対策ソフト'] = 'ウイルスを見つけて止めるソフト。USBメモリやメールからのウイルスも見つけるが、新しいウイルスに備えて、定義ファイルの更新が必要'; f.toast = '用語図鑑に「ウイルス対策ソフト」を記録した'"]
[call storage="system/toast.ks"]

;Q3 ウイルス対策ソフト／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;問題文が長いので、メッセージ欄を上に広げる（選択肢の下まで。答えたら元に戻す）
[position layer="message0" page="fore" top="388" height="320"]
[font size="22"]
#
【Q3】[r]
ウイルス対策ソフトに関する記述a〜cのうち、適切なものだけを全て挙げたものはどれか。[r]
a　USBメモリから感染するタイプのウイルスを検知できるものがある。[r]
b　定期的にウイルス対策ソフトとウイルス定義ファイルの更新を行っていても、ウイルスを検知できないことがある。[r]
c　ボットウイルスを検知できるものがある。
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="a、b"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="a、b、c"  target="*Q3_ok"  ]
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="b"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="22"  x="60"  width="1040"  y="324"  text="b、c"  target="*Q3_ng"  ]
[s]

*Q3_ok
[cm]
[resetfont]
[position layer="message0" page="fore" top="488" height="220"]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
対策ソフトは頼れるが、万能じゃない！ 更新と、ほかの対策を組み合わせる。それがフォーメーションだぜ！[p]
#
【解説】対策ソフトには、USBメモリ経由のウイルスやボットを見つけられるものがある。ただし、定義ファイルを更新していても、見つけられないウイルスはある。だから、更新を続けながら、ほかの対策も組み合わせる。[p]
@jump target="*Q3_end"

*Q3_ng
[cm]
[eval exp="f.wrong_today.push('ウイルス対策ソフト')"]
[resetfont]
[position layer="message0" page="fore" top="488" height="220"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
3つとも、正しい記述だぜ！ 対策ソフトは役に立つが、万能じゃない！[p]
#
【解説】対策ソフトには、USBメモリ経由のウイルスやボットを見つけられるものがある。ただし、定義ファイルを更新していても、見つけられないウイルスはある。だから、更新を続けながら、ほかの対策も組み合わせる。[p]
@jump target="*Q3_end"

*Q3_end
#リーダー
全部のパソコンを、ウイルス対策ソフトで調べよう。終わるまで、見ててね[p]
;タスク：30台のウイルス検査を見守る（失敗したら、やり直す）
[eval exp="f.task_type = 'update'; f.task_who = 'leader'"]
[call storage="system/task.ks"]
#
検査の結果、感染していたのは、営業のパソコン1台だけだった。ネットから外して、駆除した。[p]
[call storage="system/ticket.ks" target="*close"]
;[場面：業務前半の終わり]

#先輩
前半は、ここまで！ ハーフタイムだ！ 後半は、AIと一緒にウイルス対策の勉強をするぜ！[p]
#おまえ
AIと、ですか[p]
#先輩
そうだ！ ただし、AIが言うことを、そのまま信じるな！ 後半のテーマだぜ！[p]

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
完璧だぜ！ これなら、後半も安心だな！[p]

[elsif exp="f.correct_am >= 2"]
;◆2問正解のとき
#先輩
いい調子だぜ！ 後半も、頑張るぞ！[p]

[else]
;◆1問以下のとき
#先輩
ドンマイだぜ！ マルウェアは、種類が多い！ 後半に、整理し直すぞ！[p]
[endif]

;[場面：営業が、通りがかる]

#営業
……そこの。AI、使い始めたらしいな[p]
#おまえ
はい。今日から[p]
#営業
……AIは、便利。……前に、一度、痛い目にあった[p]
#おまえ
痛い目、ですか[p]
#営業
……客宛ての文書。AIが、存在しない製品名を書いた。……送る前に、気づいた[p]
#おまえ
危なかったですね[p]
#営業
……だから、自分の目で、確認しろ。……それが、プロ[p]
#おまえ
（営業さんの話は、説得力がある）[p]
;※営業の体験談。AIに対する警戒心を、ここで補強する
#同期
コーヒー係、今日も頼むぜ！ オデのは、お湯なんだ[p]
;タスク：同期の代わりに、コーヒーを入れる
[eval exp="f.task_type = 'coffee'; f.task_who = 'douki'"]
[call storage="system/task.ks"]

;=========================================
; 【業務後半】（問題5問）AI検証イベント（軽め）とセキュリティ
;=========================================
[eval exp="f.hud_time = '13:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：午後・パソコンの前]
[bg storage="bg_team_desk.gif" time="500"]

#先輩
さて、後半は、AIに質問してみるぜ！[p]
質問は、『ウイルス対策は、何をすればいい？』だ[p]
#おまえ
はい[p]

;[場面：AIの回答]

#AI
お答えします！ ウイルス対策は、とても簡単です！[p]
ウイルス対策ソフトを入れれば、OSの更新は、一切、不要です！ 100%、安全です！[p]
;（ツッコミ）
#おまえ
100%って、また言ってる[p]
#同期
なあ、OSの更新って、しなくていいのか？[p]
#先輩
さあ、どうする？ シュートを打つかどうかは、お前たちの判断だぜ！[p]
[eval exp="f.terms['AIの答えの確認'] = 'AIは、自信満々にまちがえることがある。使う前に、人が正しいか確かめる'; f.toast = '用語図鑑に「AIの答えの確認」を記録した'"]
[call storage="system/toast.ks"]

;Q4 AI提案の見極め（検証イベント）／2択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;選択肢2（f.ai_ok＋1）
;※不正解でも、物語は進む。被害は出ない（軽い検証イベント）
#
【Q4】[r]
AIの回答を、どう扱う？
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="そのまま採用する"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="本当に正しいか、確認してから使う"  target="*Q4_ok"  ]
[s]

*Q4_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.ai_ok += 1"]
#
【正解！】[l][r]
#先輩
いいぞ！ 疑う力が、育ってきたぜ！ 見極め成功だ！[p]
@jump target="*Q4_end"

*Q4_ng
[cm]
[eval exp="f.wrong_today.push('AIの答えの確認')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
ちょっと怪しかったな。でも大丈夫だ。今日は、練習試合だぜ！[p]
@jump target="*Q4_end"

*Q4_end
;[場面：確認する。先輩が、正しい情報を示す]

#先輩
結論から言うと、AIは間違っていたぜ！[p]
OSの更新は、必要だ！ なぜだと思う？[p]
#同期
えっと……弱点が、見つかるから……か？[p]
#先輩
ほう！ いい線いってるぜ！[p]
[eval exp="f.tk_no = '#0526'; f.tk_from = '情報システム部'; f.tk_title = '全社のパソコンに、パッチを当てる'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：パッチ――
#先輩
ソフトにも、ケガ（不具合）がある！ それを治す、ばんそうこうが「パッチ」だ！[p]
ほったらかすと、そこから攻められる。早めに貼るんだぜ！[p]
[eval exp="f.terms['パッチ'] = 'ソフトの不具合や弱点を直すための、修正プログラム'; f.toast = '用語図鑑に「パッチ」を記録した'"]
[call storage="system/toast.ks"]

;Q5 パッチ／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;※Q6の補足問題。AIの間違いを、知識で確かめる流れ
更新プログラムは、正式には、何というか知ってるか？[p]
#
【Q5】[r]
ソフトウェアの不具合を修正するために提供されるファイルのことを何というか。
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="パターンファイル"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="バックアップファイル"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="バッチファイル"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="22"  x="60"  width="1040"  y="324"  text="パッチファイル"  target="*Q5_ok"  ]
[s]

*Q5_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#先輩
そのとおり！ 弱点を直すパッチを当てるから、更新は必要なんだぜ！ ウイルス対策ソフトだけでは、守れない！[p]
#
【解説】ソフトの不具合や弱点を直すために配られるファイルが、パッチ。OSを更新すると、パッチが当たり、弱点がふさがる。[p]
@jump target="*Q5_end"

*Q5_ng
[cm]
[eval exp="f.wrong_today.push('パッチ')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
バッチじゃない、パッチだぜ！ 弱点を直す、つぎはぎのことだ！ これは大事だぞ！[p]
#
【解説】ソフトの不具合や弱点を直すために配られるファイルが、パッチ。OSを更新すると、パッチが当たり、弱点がふさがる。[p]
@jump target="*Q5_end"

*Q5_end
;[場面：AIが、フォローする]

#AI
ご指摘ありがとうございます！ 私の回答は、99%、正確でした！[p]
;（ツッコミ）
#おまえ
1%、減った[p]
#先輩
100%じゃなかったな！[p]
#同期
AIも、反省してる……のか？[p]

;――学ぶ：ファイアウォール――
#リーダー
会社のネットワークと、外の世界の間には、門番がいるんだ[p]
通っていい通信だけ通して、あやしいのは止める。「ファイアウォール」、防火壁って意味だよ[p]
[eval exp="f.terms['ファイアウォール'] = '社内のネットワークと外のインターネットの間に置いて、あやしい通信を止める「防火壁」'; f.toast = '用語図鑑に「ファイアウォール」を記録した'"]
[call storage="system/toast.ks"]

;Q6 ファイアウォール／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q6】[r]
ネットワークにおいて、外部からの不正アクセスを防ぐために内部ネットワークと外部ネットワークの間に置かれるものはどれか。
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="22"  x="60"  width="1040"  y="120"  text="DNSサーバ"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="22"  x="60"  width="1040"  y="188"  text="サーチエンジン"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="22"  x="60"  width="1040"  y="256"  text="スイッチングハブ"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="22"  x="60"  width="1040"  y="324"  text="ファイアウォール"  target="*Q6_ok"  ]
[s]

*Q6_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#先輩
入口のゴールキーパーだな！[p]
#
【解説】ファイアウォールは、内側のネットワークと外側のネットワークの間で、通信を見張り、不正なものを止める壁。[p]
@jump target="*Q6_end"

*Q6_ng
[cm]
[eval exp="f.wrong_today.push('ファイアウォール')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
火の壁（ファイアウォール）で、ゴールを守るんだぜ！[p]
#
【解説】ファイアウォールは、内側のネットワークと外側のネットワークの間で、通信を見張り、不正なものを止める壁。[p]
@jump target="*Q6_end"

*Q6_end
#リーダー
最後に、もう一つ。「セキュリティ更新をしてください」っていうメールが、みんなに届いてるんだって[p]
パッチの案内に見えるけど……おかしいところを、探してみて[p]
;タスク：あやしいメールの、おかしなところを3つ見つける（12/14 に、ログ探しから入れかえ）
[eval exp="f.task_type = 'phish'; f.task_variant = 1; f.task_who = 'leader'"]
[call storage="system/task.ks"]
[call storage="system/ticket.ks" target="*close"]

;[場面：業務後半の終わり]

#先輩
試合終了だ！ AIとの付き合い方が、少しわかってきたか？[p]
#おまえ
はい。便利だけど、確認は、必要ですね[p]
#先輩
それがわかれば、十分だぜ！[p]
#リーダー
AIは、道具だよ。使うのは、俺たちだね[p]
それを、忘れないでね。おkかな？[p]

;=========================================
; 【日報】今日やったことをまとめて、提出する
;=========================================
[eval exp="f.hud_time = '17:30'; f.hud_place = '日報'"]
[call storage="system/hud.ks"]
[call storage="system/nippo.ks"]
[if exp="f.day_rate >= 0.8"]
#リーダー
AIの答えも、ちゃんと確かめられたね。それができれば、こわいものなしだよ[p]
[elsif exp="f.day_rate >= 0.5"]
#先輩
セキュリティは、守備の基本だ！ 見直す用語は、今夜つぶしとけよ！[p]
[else]
#リーダー
セキュリティの言葉は、たくさんあるね。机の用語図鑑で、ひとつずつ見直そうね[p]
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
今日は、AIと一緒に、一日を過ごした。便利だけど、少し危なっかしい相棒だ。[p]

;[選択肢：終業後（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：同期の信頼度＋1
;選択肢3：リーダーの信頼度＋1
;選択肢4：営業の信頼度＋1
#
今日の夕方、誰と過ごす？
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="24"  x="290"  width="700"  y="120"  text="先輩と、AIの使い方を、もう少し練習する"  target="*c2_1"  ]
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="24"  x="290"  width="700"  y="195"  text="同期と、今日のセキュリティの用語を整理する"  target="*c2_2"  ]
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="24"  x="290"  width="700"  y="270"  text="リーダーに、AIとの付き合い方を相談する"  target="*c2_3"  ]
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="24"  x="290"  width="700"  y="345"  text="営業に、さっきのAIの失敗談を、詳しく聞く"  target="*c2_4"  ]
[s]

*c2_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
AIも、練習すれば、使いこなせるぜ！ 反復練習が、大事だ！[p]
#おまえ
（練習メニューが、また増えた）[p]

@jump target="*c2_end"

*c2_2
[cm]
[eval exp="f.t_douki += 1"]
;◆2を選んだ場合
#同期
マルウェア、ランサムウェア、スパイウェア。ウェアが多すぎるぜ……[p]
#おまえ
全部、ソフトウェアの仲間だからね[p]
#同期
サッカーのウェアなら、覚えやすいのによ[p]
;（ツッコミ）
#おまえ
それは、ユニフォーム[p]

@jump target="*c2_end"

*c2_3
[cm]
[eval exp="f.t_leader += 1"]
;◆3を選んだ場合
#リーダー
AIが言ったことは、一回、自分の頭を通してから使う。それがコツだね[p]
#おまえ
（深い言葉だ）[p]

@jump target="*c2_end"

*c2_4
[cm]
[eval exp="f.t_eigyo += 1"]
;◆4を選んだ場合
#営業
……AIが書いた製品名。世の中に、存在しなかった[p]
……それ以来、AIの文は、必ず読み直す[p]
#おまえ
営業さんも、苦労してるんですね[p]
#営業
……当たり前。……口数が少ないのは、苦労してるからだ[p]
@jump target="*c2_end"

*c2_end

;=========================================
; 【自宅】（リザルト）
;=========================================
;お金のイベント（第2章）：サポート詐欺（にせの警告画面）
[call storage="system/hud.ks" target="*hide"]
[bg storage="bg_home_night.gif" time="500"]
#
寝る前に、家のパソコンで、動画を見ていた。[p]
とつぜん、画面いっぱいに、赤い警告が出て、大きな音が鳴った。[p]
#パソコン
【警告】あなたのパソコンは、ウイルスに感染しています！ 今すぐ、サポートセンター（0120-XXX-XXX）に電話してください！[p]
#おまえ
（えっ……感染？ 今日、会社で見たやつと、同じ……？）[p]
#
どうする？
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="24"  x="290"  width="700"  y="150"  text="書いてある番号に、電話する"  target="*scam_call"  ]
[glink  color="black"  storage="ch1_3/scene2_3.ks"  size="24"  x="290"  width="700"  y="230"  text="電話しないで、ブラウザを閉じる"  target="*scam_close"  ]
[s]

*scam_call
[cm]
#
電話の向こうの人は、親切だった。「遠隔で直しますから、このソフトを入れてください」[p]
言われるままにソフトを入れ、「サポート料」として、2万円分の電子マネーを買って、番号を伝えた。[p]
#おまえ
（……あれ。会社のリーダーは「警告画面で、電話番号を出すウイルス対策ソフトはない」って……）[p]
[playse storage="se_wrong.mp3"]
[eval exp="f.money = Math.max(0, f.money - 20000); f.wrong_today.push('サポート詐欺'); f.toast = '所持金が 20,000円 減った……'"]
[call storage="system/toast.ks"]
#おまえ
（……やられた。あわてさせて、電話させる。これも、だましの手口だ）[p]
@jump target="*scam_end"

*scam_close
[cm]
#
ブラウザを閉じると、警告は、うそのように消えた。[p]
#おまえ
（本物のウイルス対策ソフトは、電話番号に電話させたりしない。……あわてさせるのが、手口だ）[p]
[playse storage="se_correct.mp3"]
[eval exp="f.toast = 'にせの警告画面を、見抜いた！'"]
[call storage="system/toast.ks"]

*scam_end
[eval exp="f.terms['サポート詐欺'] = 'にせの警告画面や音で「感染した」とあわてさせ、電話をかけさせて、お金や遠隔操作をだまし取る手口'"]
[call storage="system/home.ks"]

;次のファイルへ
@jump storage="ch1_3/scene2_4.ks"
