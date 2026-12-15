;=========================================
; 第4章 4日目（9月10日）
; 「仕事の1日」の形：朝会 → チケット #0920（第4章の総復習）→ 昼休み → #0921（総復習②）→ 日報 → 終業後 → 自宅 → 章末の判定 → 給料日
; この日の問題：不正アクセス禁止法・二要素認証・HTTPS・ログの保全・標的型攻撃メール・AIの答えの確認
;   右上に「今の状況」（system/hud.ks）、チケットは system/ticket.ks、タスクは system/task.ks、日報は system/nippo.ks
;=========================================

*start
[cm]
[clearfix]
[start_keyconfig]

;日の始まりの演出
[eval exp="f.tr_date = '9月10日'; f.tr_skip = ''"]
[call storage="system/transition.ks" target="*day"]

;=========================================
; 【朝】
;=========================================
[eval exp="f.hud_time = '8:50'; f.hud_place = '出社'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_walk.mp3" restart="false"]

;[bg storage="（オフィス（朝））" time="500"]
[bg storage="bg_office_summer.gif" time="500"]

#
第4章 4日目。夜勤の疲れは、ようやく、抜けてきた。[p]
#同期
おはよう！ 今日、ドアに挟まれなかったぜ！[p]
;（ツッコミ）
#おまえ
今日は、報告しなくても、いいから[p]
#同期
でも、お前が元気になって、よかったぜ[p]
#おまえ
ありがとう[p]

;[場面：営業が、書類を持って、近づく]

#営業
……そこの[p]
#おまえ
はい[p]
#営業
……客から、連絡[p]
#おまえ
えっ、何か、問題が[p]
#営業
……いや、逆[p]
……『夜間の不正アクセスへの対応が、早くて、丁寧だった』[p]
#おまえ
……！[p]
#営業
……ただし[p]
#おまえ
ただし？[p]
#営業
……客宛ての報告書。誤字が、3つ[p]
#おまえ
えっ[p]
#営業
……『ご迷惑をおかけしました』が、『ご迷惑をかけまくりました』になってた[p]
#おまえ
それは、AIの、変換です！ あ、いや、僕の確認ミスです！[p]
#営業
……AIのせいに、するな[p]
#おまえ
はい。すみません[p]
;※第3章3日目の「AIのせいにするな」の、再登場。主人公は、すぐ、自分の責任として、認める

;[場面：営業が、少し、間を置く]

#営業
……だが、客の評価は、高かった[p]
……こっちの営業成績にも、貢献した[p]
#おまえ
ありがとうございます[p]
#営業
……勘違いするな。褒めてない。事実[p]
#同期
営業さん、うれしそうだな[p]
#営業
……うれしくない[p]
;※営業の、不器用な、認め方

;[選択肢：1回目（信頼度）]
;選択肢1：営業の信頼度＋2
;選択肢2：営業の信頼度＋1
;選択肢3：営業の信頼度＋1（営業が、否定しながら、少し、照れる）
;※3択。どれを選んでも、営業の信頼度は、上がる。反応は、変わる（変数を入れる段階で追加する）
#
営業に、どう返事をする？
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="24"  x="290"  width="700"  y="120"  text="「誤字は、次から、必ず、読み返します」と、素直に、返す"  target="*c1_1"  ]
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="24"  x="290"  width="700"  y="234"  text="「お客様に、評価してもらえて、嬉しいです」と、喜ぶ"  target="*c1_2"  ]
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="24"  x="290"  width="700"  y="348"  text="「それ、褒めてますよね？」と、ツッコむ"  target="*c1_3"  ]
[s]

*c1_1
[cm]
[eval exp="f.t_eigyo += 2"]
;◆1を選んだ場合
#営業
……ああ。それでいい[p]
……次は、完璧な報告書を[p]
#おまえ
はい[p]

@jump target="*c1_end"

*c1_2
[cm]
[eval exp="f.t_eigyo += 1"]
;◆2を選んだ場合
#営業
……喜ぶのは、いい。……慢心するな[p]
#おまえ
はい[p]
#営業
……次も、同じように[p]

@jump target="*c1_end"

*c1_3
[cm]
[eval exp="f.t_eigyo += 1"]
;◆3を選んだ場合
#営業
……褒めてない[p]
#おまえ
でも、顔が、緩んで、ます[p]
#営業
……緩んでない[p]
#同期
緩んでるっすね[p]
;（照れて、去る。去り際、猫の写真の待ち受けが、ちらっと見えた）
#営業
……うるさい[p]
@jump target="*c1_end"

*c1_end

;――朝会：引き継ぎと、今日のチケット――
[eval exp="f.hud_time = '9:00'; f.hud_place = '朝会'"]
[call storage="system/hud.ks"]
#リーダー
朝会ね。引き継ぎは「アラートなし」。今日のお仕事は2件[p]
今月のおさらいの日だよ[p]
[eval exp="f.tk_total = 2"]
;=========================================
; 【業務前半】（問題5問）第4章の総復習①
;=========================================
[eval exp="f.correct_am = 0"]
[eval exp="f.hud_time = '9:30'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：会議室。先輩が、元気に、復習を出す]
[bg storage="bg_meeting_room.gif" time="500"]

#先輩
今月の総復習だぜ！ 守備は、固まったか！[p]
#おまえ
今月は、守備ばかり、でしたね[p]
#先輩
守備ができるやつは、攻めも強いんだぜ！[p]
[eval exp="f.tk_no = '#0920'; f.tk_from = 'リーダー'; f.tk_title = '第4章のおさらい①（不正アクセス）'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：不正アクセス禁止法――
#リーダー
今月のおさらいから。法律が取り締まるのは、だれのパスワードの話だったかな[p]
[eval exp="f.terms['不正アクセス禁止法'] = '他人のIDやパスワードを勝手に使ったり、無断でほかの人に教えたりすることを禁じる法律'; f.toast = '用語図鑑に「不正アクセス禁止法」を記録した'"]
[call storage="system/toast.ks"]

;Q1 不正アクセス（復習）／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;問題文がとても長いので、メッセージ欄を上に広げる（答えたら元に戻す）
[position layer="message0" page="fore" top="330" height="380"]
[font size="20"]
#
【Q1】[r]
パスワードに関連した不適切な行為a〜dのうち、不正アクセス禁止法で規制されている行為だけを全て挙げたものはどれか。[r]
a　業務を代行してもらうために、社内データベースアクセス用の自分のIDとパスワードを同僚に伝えた。[r]
b　自分のPCに、社内データベースアクセス用の自分のパスワードのメモを貼り付けた。[r]
c　電子メールに添付されていた文書をPCに取り込んだ。その文書の閲覧用パスワードを、その文書を見る権利のない人に教えた。[r]
d　人気のショッピングサイトに登録されている他人のIDとパスワードを、無断で第三者に伝えた。
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="20"  x="60"  width="1040"  y="100"  text="a、b、c、d"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="20"  x="60"  width="1040"  y="153"  text="a、c、d"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="20"  x="60"  width="1040"  y="206"  text="a、d"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="20"  x="60"  width="1040"  y="259"  text="d"  target="*Q1_ok"  ]
[s]

*Q1_ok
[cm]
[resetfont]
[position layer="message0" page="fore" top="488" height="220"]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
基本の、一番上の問題だぜ！[p]
#
【解説】不正アクセス禁止法が禁じるのは、他人のIDやパスワードを、無断で第三者に教えること。自分のIDを同僚に伝えたり、メモを貼ったりするのは、会社のルール違反にはなっても、この法律の対象ではない。[p]
@jump target="*Q1_end"

*Q1_ng
[cm]
[eval exp="f.wrong_today.push('不正アクセス禁止法')"]
[resetfont]
[position layer="message0" page="fore" top="488" height="220"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
他人のIDやパスワードを、無断で第三者に渡す行為は、法律で禁止されてるぜ！[p]
#
【解説】不正アクセス禁止法が禁じるのは、他人のIDやパスワードを、無断で第三者に教えること。自分のIDを同僚に伝えたり、メモを貼ったりするのは、会社のルール違反にはなっても、この法律の対象ではない。[p]
@jump target="*Q1_end"

*Q1_end

;――学ぶ：二要素認証――
#先輩
本人確認の材料は、3種類！ 種類のちがう2つを組み合わせるんだったな！[p]
[eval exp="f.terms['二要素認証'] = '「知っているもの」「持っているもの」「体の特徴」のうち、種類のちがう2つを組み合わせて本人を確かめる方法'; f.toast = '用語図鑑に「二要素認証」を記録した'"]
[call storage="system/toast.ks"]

;Q2 多要素認証（復習）／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q2】[r]
二要素認証の説明として、最も適切なものはどれか。
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="22"  x="60"  width="1040"  y="120"  text="所有物、記憶及び生体情報の3種類のうちの2種類を使用して認証する方式"  target="*Q2_ok"  ]
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="22"  x="60"  width="1040"  y="188"  text="人間の生体器官や筆跡などを使った認証で、認証情報の2か所以上の特徴点を使用して認証する方式"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="22"  x="60"  width="1040"  y="256"  text="文字、数字及び記号のうち2種類以上を組み合わせたパスワードを用いて利用者を認証する方式"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="22"  x="60"  width="1040"  y="324"  text="利用者を一度認証することで二つ以上のシステムやサービスなどを利用できるようにする方式"  target="*Q2_ng"  ]
[s]

*Q2_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
鍵が、二重だな！[p]
#
【解説】本人確認の材料は、「持っているもの」「知っているもの」「身体の特徴」の3種類。このうち、種類の違うものを2つ組み合わせるのが、二要素認証。[p]
@jump target="*Q2_end"

*Q2_ng
[cm]
[eval exp="f.wrong_today.push('二要素認証')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
種類の違うものを、2つ組み合わせるのが、二要素認証だぜ！[p]
#
【解説】本人確認の材料は、「持っているもの」「知っているもの」「身体の特徴」の3種類。このうち、種類の違うものを2つ組み合わせるのが、二要素認証。[p]
@jump target="*Q2_end"

*Q2_end

;――学ぶ：HTTPS――
#リーダー
そういえば先週、お客さまから「サイトに『安全ではありません』と出る」って問い合わせがあってね[p]
調べたら、サーバ証明書の期限切れだったんだ。HTTPSのおさらいもしておこう[p]
[eval exp="f.terms['HTTPS'] = '通信を暗号化して、サーバ証明書で接続先が本物かを確かめる仕組み。証明書には有効期限がある'; f.toast = '用語図鑑に「HTTPS」を記録した'"]
[call storage="system/toast.ks"]

;Q3 HTTPS／4択（新しく作った問題）
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q3】[r]
Webサイトとの通信をHTTPSにすることで得られる効果として、適切なものはどれか。
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="22"  x="60"  width="1040"  y="120"  text="サイトに書かれている情報が、すべて正しいことが保証される。"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="22"  x="60"  width="1040"  y="188"  text="利用者のパソコンが、ウイルスに感染しなくなる。"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="22"  x="60"  width="1040"  y="256"  text="通信の速度が、必ず速くなる。"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="22"  x="60"  width="1040"  y="324"  text="通信内容が暗号化され、サーバ証明書によって、接続先のサーバが本物かを確かめられる。"  target="*Q3_ok"  ]
[s]

*Q3_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#先輩
そうだ！ 中身は暗号で守って、相手が本物かは証明書で確かめる。ダブルで守るんだぜ！[p]
#
【解説】HTTPSは、SSL/TLSを使って通信内容を暗号化し、サーバ証明書によって接続先が正しいサーバかを確認できる仕組み。サイトの内容の正しさや、ウイルス感染の防止までは保証しない。[p]
サーバ証明書には有効期限があり、更新を忘れるとブラウザに警告が出て、利用者がサイトを見られなくなる。[p]
@jump target="*Q3_end"

*Q3_ng
[cm]
[eval exp="f.wrong_today.push('HTTPS')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
HTTPSが守ってくれるのは「通信の中身」と「相手が本物か」なんだ。サイトの内容や、ウイルスまでは守れないよ[p]
#
【解説】HTTPSは、SSL/TLSを使って通信内容を暗号化し、サーバ証明書によって接続先が正しいサーバかを確認できる仕組み。サイトの内容の正しさや、ウイルス感染の防止までは保証しない。[p]
サーバ証明書には有効期限があり、更新を忘れるとブラウザに警告が出て、利用者がサイトを見られなくなる。[p]
@jump target="*Q3_end"

*Q3_end
#リーダー
おさらいの最後に、ログイン失敗のログから、あやしい行を探してみて[p]
;タスク：ログイン失敗のログから、ERROR の行を探す
[eval exp="f.task_type = 'log'; f.task_who = 'leader'"]
[call storage="system/task.ks"]
[call storage="system/ticket.ks" target="*close"]

;[場面：業務前半の終わり]

#先輩
前半終了だ！ ハーフタイムだぜ！[p]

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
完璧だぜ！ 夜勤の経験が、血肉になってるな！[p]

[elsif exp="f.correct_am >= 2"]
;◆2問正解のとき
#先輩
いい調子だぜ！ 後半も、集中しろ！[p]

[else]
;◆1問以下のとき
#先輩
ドンマイだ！ 夜勤明けの影響が、残ってるのか！ 後半に、取り返すぞ！[p]
[endif]

;[場面：同期との会話]

#同期
なあ、オデ、決めたことがあるんだ[p]
#おまえ
何を[p]
#同期
機械を、克服する！[p]
#おまえ
えっ[p]
#同期
まずは、プリンタの紙詰まりの直し方を、覚えるぜ[p]
#おまえ
小さい目標から、いいね[p]
#同期
でも、先輩、教えてくれるかな[p]
#おまえ
先輩は、全力で、教えてくれると思うよ[p]
#同期
全力すぎて、プリンタが壊れそうだよな[p]
#おまえ
それは、ありうる[p]
#同期
コーヒー係、今日も頼むぜ！[p]
;タスク：同期のために、コーヒーを入れる
[eval exp="f.task_type = 'coffee'; f.task_who = 'douki'"]
[call storage="system/task.ks"]

;=========================================
; 【業務後半】（問題5問）第4章の総復習②
;=========================================
[eval exp="f.hud_time = '13:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：午後・小会議室]
[bg storage="bg_meeting_small.gif" time="500"]

#リーダー
後半は、実践的な復習だね[p]
[eval exp="f.tk_no = '#0921'; f.tk_from = 'リーダー'; f.tk_title = '第4章のおさらい②（ログ・あやしいメール・AI）'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：ログの保全――
#先輩
あの夜、ログを消さなかったのは、なぜだった？[p]
[eval exp="f.terms['ログの保全'] = '不正アクセスの疑いがあるとき、ログを消さずに残しておくこと。原因や被害の範囲を調べる証拠になる'; f.toast = '用語図鑑に「ログの保全」を記録した'"]
[call storage="system/toast.ks"]

;Q4 ログの保全（復習）／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q4】[r]
不正アクセスの疑いがあるとき、ログを、消さずに残す、理由は？
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="22"  x="60"  width="1040"  y="120"  text="ディスクが、空くから"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="22"  x="60"  width="1040"  y="188"  text="社長に、見せるため"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="22"  x="60"  width="1040"  y="256"  text="原因や被害範囲を、調べる手がかりになる"  target="*Q4_ok"  ]
[s]

*Q4_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#リーダー
ログは、事件の証拠だね[p]
@jump target="*Q4_end"

*Q4_ng
[cm]
[eval exp="f.wrong_today.push('ログの保全')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
消すと、原因がわからなくなるよ[p]
@jump target="*Q4_end"

*Q4_end

;――学ぶ：標的型攻撃メール――
#先輩
人の油断をねらう手口は、メールでも来るぞ！ 取引先の名前で「請求書です」ってな！[p]
[eval exp="f.terms['標的型攻撃メール'] = '特定の組織や人をねらい、取引先や上司などを装って、ウイルス付きの添付ファイルやリンクを開かせるメール'; f.toast = '用語図鑑に「標的型攻撃メール」を記録した'"]
[call storage="system/toast.ks"]

;Q5 標的型攻撃メール／4択（新しく作った問題）
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q5】[r]
標的型攻撃メールの説明として、最も適切なものはどれか。
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="22"  x="60"  width="1040"  y="120"  text="特定の組織や人をねらい、取引先や上司などを装って、ウイルス付きの添付ファイルやリンクを開かせようとする。"  target="*Q5_ok"  ]
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="22"  x="60"  width="1040"  y="222"  text="不特定多数の人に、同じ内容の広告メールを大量に送りつける。"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="22"  x="60"  width="1040"  y="290"  text="メールサーバに大量のメールを送りつけて、サービスを止める。"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="22"  x="60"  width="1040"  y="358"  text="送信されたメールの内容を、途中で盗み見て書き換える。"  target="*Q5_ng"  ]
[s]

*Q5_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#先輩
そうだ！ 知り合いの名前で来るから、いちばん、たちが悪いんだぜ！[p]
#
【解説】標的型攻撃メールは、特定の組織や人をねらって、取引先・上司・公的機関などを装い、ウイルス付きの添付ファイルや、にせサイトへのリンクを開かせようとする攻撃。内容が本物らしいので見抜きにくい。[p]
少しでもあやしいと感じたら、開かずに、別の方法（電話など）で送信者に確認し、担当部署に報告する。[p]
@jump target="*Q5_end"

*Q5_ng
[cm]
[eval exp="f.wrong_today.push('標的型攻撃メール')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
ちがうぞ！ ねらいは「おまえ」だ。知り合いのふりをして、近づいてくるんだ！[p]
#
【解説】標的型攻撃メールは、特定の組織や人をねらって、取引先・上司・公的機関などを装い、ウイルス付きの添付ファイルや、にせサイトへのリンクを開かせようとする攻撃。内容が本物らしいので見抜きにくい。[p]
少しでもあやしいと感じたら、開かずに、別の方法（電話など）で送信者に確認し、担当部署に報告する。[p]
@jump target="*Q5_end"

*Q5_end

;[場面：パソコンの画面に、AIが、現れる]

#AI
こんにちは！ 100%、確実な、セキュリティ対策を、お教えします！[p]
全社員のパスワードを、『1234』に、統一してください！ 覚えやすくて、絶対に、安全です！[p]
#おまえ
…………[p]
#先輩
……ツッコミ、入れていいか？[p]
#おまえ
どうぞ[p]
#先輩
パスワード、全員同じ、1234だと！？ オウンゴールだぜ！[p]
#リーダー
おやおや。それは、最も危険な設定だね[p]
#同期
AI、もうちょっと学習しろよ……[p]
[eval exp="f.terms['AIの答えの確認'] = 'AIは、自信満々にまちがえることがある。使う前に、人が正しいか確かめる'; f.toast = '用語図鑑に「AIの答えの確認」を記録した'"]
[call storage="system/toast.ks"]

;Q6 AI提案の見極め（総復習・検証イベント）／2択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;選択肢2（f.ai_ok＋1）
;※第1章1日目のQ7（パスワードの管理）の、復習。AIの正確さは、……0%
#
【Q6】[r]
AIの提案を、どう扱う？
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="22"  x="60"  width="1040"  y="120"  text="そのまま、採用する"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="22"  x="60"  width="1040"  y="188"  text="危険な提案だと、判断して、採用しない"  target="*Q6_ok"  ]
[s]

*Q6_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.ai_ok += 1"]
#
【正解！】[l][r]
#おまえ
パスワードは、複雑で、使い回さない。これは、入社した日の、基本だ[p]
#先輩
ナイス判断だぜ！ 4月の練習が、ここで活きたな！[p]
@jump target="*Q6_end"

*Q6_ng
[cm]
[eval exp="f.wrong_today.push('AIの答えの確認')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
待て、新人！ それは、さすがにアウトだぜ！[p]
#リーダー
4月に戻ろうか。パスワードの基本からね[p]
@jump target="*Q6_end"

*Q6_end
#リーダー
最後に、このメールを見てみて。社長から……に見えるけど、本当かな？[p]
;タスク：あやしいメール（社長のふりをした、標的型攻撃）の、おかしなところを3つ見つける（12/14 に、シュレッダーから入れかえ）
[eval exp="f.task_type = 'phish'; f.task_variant = 2; f.task_who = 'leader'"]
[call storage="system/task.ks"]
[call storage="system/ticket.ks" target="*close"]
;[場面：AIが、しゅんとする]

#AI
……私の回答は、……0%、正確でした[p]
;（ツッコミ）
#おまえ
ついに、0%[p]
#AI
でも、私は、あなたを、信じています[p]
#おまえ
僕の信頼度の話は、してない[p]
#同期
AI、泣きそうだぜ[p]
#先輩
泣くな、AI！ 俺が慰める！[p]
#おまえ
先輩は、余計に、慰めないでください[p]

;[場面：業務後半の終わり]

#先輩
今月の練習は、これで終わりだ！ よくやったぜ、新人！[p]
#リーダー
今月は、本当に頑張ったね。おkだよ[p]
#おまえ
ありがとうございます[p]

;=========================================
; 【日報】今日やったことをまとめて、提出する
;=========================================
[eval exp="f.hud_time = '17:30'; f.hud_place = '日報'"]
[call storage="system/hud.ks"]
[call storage="system/nippo.ks"]
[if exp="f.day_rate >= 0.8"]
#リーダー
今月は、夜の当番もあって大変だったね。でも、ばっちりだよ[p]
[elsif exp="f.day_rate >= 0.5"]
#先輩
夏の失敗から、ここまで来たな！ 胸を張れ！[p]
[else]
#リーダー
見直す用語は、明日の面談の前に、もう一回だけ確認しようね[p]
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
第4章の、最後の夕方。[p]
夕焼けが、オフィスを、オレンジ色に、染めている。[p]

;[選択肢：終業後（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：同期の信頼度＋1
;選択肢3：リーダーの信頼度＋1
;選択肢4：営業の信頼度＋1
#
今日の夕方、誰と過ごす？
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="24"  x="290"  width="700"  y="120"  text="先輩と、今月の振り返りをする"  target="*c2_1"  ]
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="24"  x="290"  width="700"  y="195"  text="同期と、プリンタの、紙詰まりを、練習する"  target="*c2_2"  ]
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="24"  x="290"  width="700"  y="270"  text="リーダーに、これからの、成長について、聞く"  target="*c2_3"  ]
[glink  color="black"  storage="ch4_6/scene4_4.ks"  size="24"  x="290"  width="700"  y="345"  text="営業に、報告書の、書き方を、教わる"  target="*c2_4"  ]
[s]

*c2_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
今月は、お前が、立派に成長したぜ！[p]
俺も、お前に負けないように、頑張る！[p]
;（ツッコミ）
#おまえ
先輩は、パッチの、当て忘れから、頑張ってください[p]
#先輩
……言うな！[p]

@jump target="*c2_end"

*c2_2
[cm]
[eval exp="f.t_douki += 1"]
;◆2を選んだ場合
#同期
紙詰まりを直すには、まず、電源を切って[p]
#おまえ
そのとおり[p]
#同期
次に、紙を、ゆっくり引き抜く[p]
#おまえ
慎重に、ゆっくりね[p]
#同期
あ、破れた。ウオォォォッ！[p]
#おまえ
それが、よくある、失敗だよ[p]

@jump target="*c2_end"

*c2_3
[cm]
[eval exp="f.t_leader += 1"]
;◆3を選んだ場合
#リーダー
次は、11月だね。会社の経営や、法務の勉強になるよ[p]
今までは、守りの勉強。次は、会社全体を見る勉強だね[p]
#おまえ
楽しみです[p]

@jump target="*c2_end"

*c2_4
[cm]
[eval exp="f.t_eigyo += 1"]
;◆4を選んだ場合
#営業
……報告書は、誰が読むかを、考えて書け[p]
……客が読むなら、専門用語を、減らせ[p]
……社長が読むなら、結論を、先に[p]
#おまえ
なるほど[p]
#営業
……今日の授業料は、高い[p]
#おまえ
えっ[p]
;（珍しく、笑う）
#営業
……冗談だ[p]
@jump target="*c2_end"

*c2_end

;=========================================
; 【自宅】（リザルト）
;=========================================
[call storage="system/home.ks"]

;=========================================
; 【第4章の章末：途中判定】
;=========================================
[fadeoutbgm time="1500"]
;※3つ目の途中判定。見極め回数・スキル（正解数）・信頼度の、合計点で判定する
;※基準の数値は、配点が決まってから決める（今は、仮）

;[判定の場面：10月の終わりの夜・当番室]
[bg storage="bg_dutyroom_night.gif" time="500"]

#
10月の終わり。2回目の、夜間オンコールの、夜だ。[p]
先輩とリーダーは、今夜も、外出している。[p]

;▼分岐（合計点が、基準以上か、未満か）
[if exp="f.term_ok >= f.term_q * 0.6"]
;◆基準以上のとき（合格）
;[場面：午前3時。静かな夜]
#
午前3時。静かな夜が、続いている。[p]
;[効果音：小さな、アラート音]
[playse storage="se_alarm01.mp3" buf="1" loop="true" volume="40"]
#おまえ
……ログイン失敗の、連続。短時間に、何十回も[p]
総当たり攻撃の、可能性がある[p]
ログは、消さずに、残して。疑わしい通信を、一時的に、止める[p]
リーダーに、報告[p]
[stopse buf="1"]
;[効果音：電話の、呼び出し音]
;※この効果音のファイルはまだないので、鳴らさない
#リーダー
……もしもし。新人さん？ どうしたんだい[p]
#おまえ
総当たり攻撃の、疑いです。対応は、済ませました[p]
#リーダー
……さすがだね。朝、詳しく聞くよ[p]
#
その夜も、無事に、乗り切った。[p]
翌朝。社長室。[p]
#社長
ふっ……昨夜の対応は、聞いたぜ[p]
#おまえ
はい[p]
#社長
……もう、一人前だな[p]
#おまえ
えっ[p]
#社長
ただし、慢心するなよ。次は、年末だ[p]
#おまえ
はい[p]
;→ 第5章 1日目へ

[else]
;◆基準未満のとき（バッドエンド：夜間の不正アクセスを見逃した）
;[場面：午前3時。静かな夜]
#
午前3時。静かな夜が、続いている。[p]
;[効果音：小さな、アラート音]
[playse storage="se_alarm01.mp3" buf="1" loop="true" volume="40"]
#おまえ
……ん？ アラートが、鳴ってる[p]
#おまえ
でも、前にも、誤報が、あった[p]
#おまえ
様子を、見よう[p]
;※本来なら、確認すべき場面。知識や判断が、足りない結果として、見逃してしまう
#
アラートは、その後も、鳴り続けた。[p]
#
主人公は、うとうとして、気づかなかった。[p]
[stopse buf="1"]
;[場面：翌朝・オフィス]
[bg storage="bg_office_summer.gif" time="500"]
#
午前8時。[p]
#社長
新人……夜間に、何があった[p]
#おまえ
えっ、何も、なかったと……[p]
#社長
お客様のサーバから、データが流出してるぜ……！[p]
#おまえ
そんな……[p]
#リーダー
ログを、見たよ。午前3時にアラートが鳴っていたのに、対応していないね[p]
#先輩
新人……どうして、報告しなかった！[p]
#おまえ
……誤報だと、思いました[p]
#営業
……誤報かどうかを、確認するのが、仕事だ[p]
#社長
いいか、よく聞け……お前に、夜間は、任せられない[p]
#社長
……今日で、終わりだ[p]
#同期
…………[p]
#おまえ
……最後に、一つだけ、いいですか[p]
#社長
なんだ[p]
#おまえ
うとうとしていた、僕が、悪いんですが、なぜ、夜勤の人が、一人だけだったんですか[p]
#社長
……それは、俺が決めた[p]
#おまえ
それ、会社の問題では[p]
#社長
……[p]
#先輩
社長、一本取られたっスね！[p]
#社長
いいか、よく聞け……[p]
#先輩
……はいっス[p]
;※重く終わらないように、主人公のツッコミと、社長の反応で、締める
;→ バッドエンド3「夜間の不正アクセスを見逃した」を、エンド一覧に記録して、タイトルへ
@jump storage="ending/end06.ks"
[endif]

;次のファイルへ
;章の終わり
[eval exp="f.tr_chapter = '第4章'; f.tr_next = '第5章「全財産ビンゴの夜」'"]
[call storage="system/transition.ks" target="*chapter_end"]
;給料日
[eval exp="f.pay_date = '10月25日'"]
[call storage="system/payday.ks"]

@jump storage="ch4_6/scene5_1.ks"
