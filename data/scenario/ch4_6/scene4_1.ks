;=========================================
; 第4章 1日目（9月7日）
; 「仕事の1日」の形：朝会 → チケット #0907（ログイン失敗の嵐）→ 昼休み → #0908（オンコールの準備）→ 日報 → 終業後 → お金のイベント → 自宅
; この日の問題：不正アクセス禁止法・総当たり攻撃・二要素認証・オンコール・AIの答えの確認・ソーシャルエンジニアリング
;   右上に「今の状況」（system/hud.ks）、チケットは system/ticket.ks、タスクは system/task.ks、日報は system/nippo.ks
;=========================================

*start
[cm]
[clearfix]
[start_keyconfig]
;章セレクトで、この章を選べるようにする
[eval exp="sf.reach_ch4 = true"]

;章の始まり：章ごとの判定のために、問題の数を数え直す
[eval exp="f.term_q = 0; f.term_ok = 0"]
[eval exp="f.tr_chapter = '第4章'; f.tr_title = '午前3時の、監視者たち'; f.tr_date = '9月7日'; f.tr_skip = '～ 1か月後 ～'"]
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
第3章が終わって、1か月が過ぎた。[p]
9月。まだ暑いが、朝晩は、少しだけ、涼しい。[p]

;[bg storage="（オフィス（朝））" time="500"]
;[場面：会社の前（9月。まだ夏）]
[bg storage="bg_company_front_summer.gif" time="500"]

第4章 1日目。入社して、半年が、過ぎた。[p]
#同期
おはよう！ 今日、ドアに挟まれなかったぜ！[p]
;（ツッコミ）
#おまえ
その報告、もう、いらないと思う[p]
#同期
でも、挟まれない日は、記念日だからよ[p]
#おまえ
記念日が、多すぎる[p]

;[場面：オフィスに入る]
[bg storage="bg_office_summer.gif" time="500"]
;[場面：社長が、全員を、集める]

#社長
ふっ……全員、集まれ[p]
#先輩
おお、社長が、一回転してないっス！ これは、何かあるぜ！[p]
#リーダー
先輩、しっ[p]
#社長
いいか、よく聞け……来週から、夜間のオンコールを、始める[p]
#おまえ
オンコール……夜中の、呼び出し待機ですね[p]
#社長
そうだ。サーバが夜に止まっても、困るからな[p]
夜間の当番は、新人に、任せるぜ[p]
#おまえ
えっ[p]
#先輩
新人一人で、っスか！？[p]
#社長
……そうだ[p]
#リーダー
社長、それは、さすがに……[p]
#社長
リーダーと先輩は、来週から3日間、研修で不在だ[p]
ちょうどいい。……試す、機会だぜ[p]
#おまえ
（試す、機会って、言った）[p]

;[場面：主人公の、頭の中]

（7月の、あの日が、よみがえる）[p]
（ログ……削除……AI……社長の、低い声……）[p]
#同期
おい、顔が、真っ青だぞ[p]
#おまえ
大丈夫……たぶん[p]
#同期
たぶん、はやめろって[p]
#おまえ
そこは、聞き逃して[p]

;[選択肢：1回目（信頼度）]
;選択肢1：先輩の信頼度＋1
;選択肢2：リーダーの信頼度＋1
;選択肢3：同期の信頼度＋1
;※どれを選んでも、次の場面につながる
#
不安な気持ちを、誰かに、聞いてもらう？
;選択肢のボタンの間かくがそろっていなかったので、横に広げて1行にし、縦の間かくを75にそろえた
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="24"  x="60"  width="1040"  y="120"  text="先輩に、「一人で、できるでしょうか」と、聞く"  target="*c1_1"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="24"  x="60"  width="1040"  y="195"  text="リーダーに、「何に、気をつければ、いいですか」と、聞く"  target="*c1_2"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="24"  x="60"  width="1040"  y="270"  text="同期に、「夜、電話しても、いい？」と、頼む"  target="*c1_3"  ]
[s]

*c1_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
できるぜ！ 俺が見込んだ、新人だ！[p]
ただし、不安な気持ちは、大事にしろ！ 不安があるから、確認するんだ。キーパーは、ビビりなくらいがちょうどいいぜ！[p]
#おまえ
はい[p]

@jump target="*c1_end"

*c1_2
[cm]
[eval exp="f.t_leader += 1"]
;◆2を選んだ場合
#リーダー
慌てない、抱えない、記録する。この3つだね[p]
それと、判断に迷ったら、必ず誰かに電話すること。おkかな[p]
#おまえ
誰かに、電話……[p]

@jump target="*c1_end"

*c1_3
[cm]
[eval exp="f.t_douki += 1"]
;◆3を選んだ場合
#同期
おう、もちろんだ！ 夜でも電話に出るぜ！[p]
ただし、機械の質問は、苦手だからな[p]
#おまえ
それは、知ってる[p]
@jump target="*c1_end"

*c1_end

;――朝会：引き継ぎと、今日のチケット――
[eval exp="f.hud_time = '9:00'; f.hud_place = '朝会'"]
[call storage="system/hud.ks"]
#リーダー
朝会ね。引き継ぎは「夜中に、ログインの失敗が、たくさん」。ちょっと気になるね[p]
今日のお仕事は2件。来週から始まる、夜のオンコールの準備もするよ[p]
[eval exp="f.tk_total = 2"]
;=========================================
; 【業務前半】（問題5問）不正アクセスの基礎
;=========================================
[eval exp="f.correct_am = 0"]
[eval exp="f.hud_time = '9:30'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：会議室]
[bg storage="bg_meeting_room.gif" time="500"]

#リーダー
オンコールで一番怖いのは、夜中の不正アクセスだね[p]
今日は、その基礎を、勉強しよう[p]
[eval exp="f.tk_no = '#0907'; f.tk_from = '情報システム部'; f.tk_title = '海外から、ログインの失敗が大量に来ている'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：不正アクセス禁止法――
#リーダー
「不正アクセス禁止法」っていう法律があるんだ。他人のIDやパスワードを、勝手に使ったり[p]
持ち主に無断で、ほかの人に教えたりするのを、禁止してるんだよ[p]
#先輩
自分のパスワードを貼っておくのは、会社のルール違反だけどな！ 法律が取り締まるのは「他人の」ってところだぜ！[p]
[eval exp="f.terms['不正アクセス禁止法'] = '他人のIDやパスワードを勝手に使ったり、無断でほかの人に教えたりすることを禁じる法律'; f.toast = '用語図鑑に「不正アクセス禁止法」を記録した'"]
[call storage="system/toast.ks"]

;Q1 不正アクセス禁止法／4択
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
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="20"  x="60"  width="1040"  y="100"  text="a、b、c、d"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="20"  x="60"  width="1040"  y="153"  text="a、c、d"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="20"  x="60"  width="1040"  y="206"  text="a、d"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="20"  x="60"  width="1040"  y="259"  text="d"  target="*Q1_ok"  ]
[s]

*Q1_ok
[cm]
[resetfont]
[position layer="message0" page="fore" top="488" height="220"]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#リーダー
他人のIDとパスワードを、勝手に渡すのも、法律で禁止だよ。夜中でも、油断しないでね[p]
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
#リーダー
他人のIDやパスワードを、無断で第三者に渡す行為が、規制されているんだ[p]
#
【解説】不正アクセス禁止法が禁じるのは、他人のIDやパスワードを、無断で第三者に教えること。自分のIDを同僚に伝えたり、メモを貼ったりするのは、会社のルール違反にはなっても、この法律の対象ではない。[p]
@jump target="*Q1_end"

*Q1_end

;――学ぶ：総当たり攻撃――
#先輩
「0000」「0001」「0002」……って、全部の組み合わせを機械で試してくる攻撃がある！[p]
シュートを、ゴールに入るまで、ひたすら打ち続けるような、力ずくの作戦だぜ！[p]
[eval exp="f.terms['総当たり攻撃'] = 'パスワードになりそうな組み合わせを、機械で片っ端から全部試す攻撃。ブルートフォース攻撃ともいう'; f.toast = '用語図鑑に「総当たり攻撃」を記録した'"]
[call storage="system/toast.ks"]

;Q2 総当たり攻撃／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q2】[r]
パスワードを、片っ端から、機械的に、試していく攻撃は？
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="早押し攻撃"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="水やり攻撃"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="総当たり攻撃（ブルートフォース攻撃）"  target="*Q2_ok"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="324"  text="逆立ち攻撃"  target="*Q2_ng"  ]
[s]

*Q2_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#リーダー
だから、強いパスワードが必要なんだ[p]
#
【解説】総当たり攻撃は、可能な組み合わせを、順番に、全部試す。簡単なパスワードは、すぐ破られる。[p]
@jump target="*Q2_end"

*Q2_ng
[cm]
[eval exp="f.wrong_today.push('総当たり攻撃')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
片っ端から、力ずくで試す攻撃だよ[p]
#
【解説】総当たり攻撃は、可能な組み合わせを、順番に、全部試す。簡単なパスワードは、すぐ破られる。[p]
@jump target="*Q2_end"

*Q2_end
;[場面転換：主人公が、画面を見て、固まる]

#おまえ
……『ログ』って、今、言いました？[p]
#リーダー
言ってないけど[p]
#おまえ
そうですか……[p]
#同期
ログ、でビクッとしてるぜ[p]
#おまえ
してない[p]
#同期
してたぜ[p]
#先輩
俺の新人は、繊細だな！[p]
;※7月の失敗のトラウマを、コメディで描く場面

;――学ぶ：二要素認証――
#リーダー
本人確認の材料は、3種類あるんだ。知っているもの、持っているもの、それから、指紋みたいな体の特徴[p]
このうち、種類のちがう2つを組み合わせるのが「二要素認証」。1章で、スマホの番号を入れたよね[p]
[eval exp="f.terms['二要素認証'] = '「知っているもの（パスワード）」「持っているもの（スマホ）」「体の特徴（指紋）」のうち、種類のちがう2つを組み合わせて本人を確かめる方法'; f.toast = '用語図鑑に「二要素認証」を記録した'"]
[call storage="system/toast.ks"]

;Q3 二要素認証／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q3】[r]
二要素認証の説明として、最も適切なものはどれか。
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="所有物、記憶及び生体情報の3種類のうちの2種類を使用して認証する方式"  target="*Q3_ok"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="人間の生体器官や筆跡などを使った認証で、認証情報の2か所以上の特徴点を使用して認証する方式"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="文字、数字及び記号のうち2種類以上を組み合わせたパスワードを用いて利用者を認証する方式"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="324"  text="利用者を一度認証することで二つ以上のシステムやサービスなどを利用できるようにする方式"  target="*Q3_ng"  ]
[s]

*Q3_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#リーダー
鍵が、二重になるんだね[p]
#
【解説】本人確認の材料は、「持っているもの」「知っているもの」「身体の特徴」の3種類。このうち、種類の違うものを2つ組み合わせるのが、二要素認証。[p]
@jump target="*Q3_end"

*Q3_ng
[cm]
[eval exp="f.wrong_today.push('二要素認証')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
種類の違うものを、2つ組み合わせるのが、二要素認証だよ。パスワードの文字種を増やすだけでは、二要素じゃないんだ[p]
#
【解説】本人確認の材料は、「持っているもの」「知っているもの」「身体の特徴」の3種類。このうち、種類の違うものを2つ組み合わせるのが、二要素認証。[p]
@jump target="*Q3_end"

*Q3_end
#リーダー
対策として、管理者のアカウントにも、二要素認証を設定しよう。やってみて[p]
;タスク：管理者アカウントに、二要素認証を設定する
[eval exp="f.task_type = 'code'; f.task_who = 'leader'"]
[call storage="system/task.ks"]
[call storage="system/ticket.ks" target="*close"]

;[場面：業務前半の終わり]

#リーダー
前半は、ここまでだね。お昼にしよう[p]
#おまえ
はい[p]
#リーダー
……ログは、消さないよ。おkだね[p]
;（顔が、少し、赤い）
#おまえ
……はい[p]
;※リーダーの、さりげない冗談。主人公の、トラウマを、笑いで包む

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
よくできてるぜ！ 7月の失敗も、ちゃんと栄養になってるな！[p]
#おまえ
そう、言ってもらえると、救われます[p]

[elsif exp="f.correct_am >= 2"]
;◆2問正解のとき
#先輩
いい調子だぜ！ 後半も、頑張れ！[p]

[else]
;◆1問以下のとき
#先輩
ドンマイだぜ！ 夜のオンコールの前に、後半で取り返すぞ！[p]
[endif]

;[場面：営業が、近づく]

#営業
……そこの。来週から、夜の当番らしいな[p]
#おまえ
はい[p]
#営業
……夜に客のシステムが止まったら、こっちの携帯が鳴る[p]
#おまえ
……すみません[p]
#営業
……謝るな。……判断を、誤るな[p]
……AIにも、頼りすぎるな。最後に判断するのは、お前[p]
#おまえ
はい。肝に銘じます[p]
;（小声）
#営業
……頑張れ[p]
#おまえ
（営業さんが、応援してくれた）[p]
#同期
昼のコーヒー当番、頼むぜ！[p]
;タスク：同期のために、コーヒーを入れる
[eval exp="f.task_type = 'coffee'; f.task_who = 'douki'"]
[call storage="system/task.ks"]

;=========================================
; 【業務後半】（問題5問）オンコールの準備
;=========================================
[eval exp="f.hud_time = '13:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：午後・会議室]
[bg storage="bg_meeting_room.gif" time="500"]

#先輩
後半は、オンコールの準備だぜ！[p]
#リーダー
当番のための手順書も、確認しようね[p]
[eval exp="f.tk_no = '#0908'; f.tk_from = 'リーダー'; f.tk_title = 'オンコール（夜の当番）の手順書を作る'"]
[call storage="system/ticket.ks" target="*in"]

;――学ぶ：オンコール――
#リーダー
夜や休みの日も、何かあったら連絡がくるように、交代で待っておく。それが「オンコール」だよ[p]
[eval exp="f.terms['オンコール'] = '夜や休日に、障害の連絡を受けたらすぐ対応できるように、待機しておく体制'; f.toast = '用語図鑑に「オンコール」を記録した'"]
[call storage="system/toast.ks"]

;Q4 オンコール／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q4】[r]
システムの障害に備えて、夜間や休日に、連絡を受けられる状態で待機する体制を、何という？
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="オーバーフロー"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="オフライン"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="オンデマンド"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="324"  text="オンコール"  target="*Q4_ok"  ]
[s]

*Q4_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#先輩
そのとおり！ 夜の、守備位置だぜ！[p]
#
【解説】オンコールは、障害の連絡に、すぐ対応できるよう、待機すること。[p]
@jump target="*Q4_end"

*Q4_ng
[cm]
[eval exp="f.wrong_today.push('オンコール')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#先輩
呼ばれたら、すぐ動く。それが、オンコールだぜ！[p]
#
【解説】オンコールは、障害の連絡に、すぐ対応できるよう、待機すること。[p]
@jump target="*Q4_end"

*Q4_end

;――学ぶ：systemctl――
#リーダー
じゃあ、手順書の中身だね。夜中に「サイトが、見られない」と電話が来たら、まず、そのサービスが、動いているかを、確かめるんだ[p]
#先輩
サービスの「状態」を見るのも、止まったサービスを「起動し直す」のも、「systemctl」だぜ！[p]
監督が、選手に「出ろ」「休め」って、指示する感じだ！[p]
[eval exp="f.terms['systemctl'] = 'サービス（Webサーバなど、裏で動き続けるプログラム）の状態を確かめたり、起動・停止・再起動したりするLinuxのコマンド'; f.toast = '用語図鑑に「systemctl」を記録した'"]
[call storage="system/toast.ks"]

;Q5 systemctl／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q5】[r]
Webサーバなどのサービスが、動いているかを確かめたり、起動し直したりするコマンドは？
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="cd"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="ls"  target="*Q5_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="systemctl"  target="*Q5_ok"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="324"  text="mkdir"  target="*Q5_ng"  ]
[s]

*Q5_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#先輩
監督の指示は、systemctl！ ナイスだぜ！[p]
#
【解説】systemctl は、サービスの状態を確認したり（status）、起動・停止・再起動したり（start・stop・restart）するコマンド。[p]
@jump target="*Q5_end"

*Q5_ng
[cm]
[eval exp="f.wrong_today.push('systemctl')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
サービスの、監督役は、systemctl だよ[p]
#
【解説】systemctl は、サービスの状態を確認したり（status）、起動・停止・再起動したり（start・stop・restart）するコマンド。[p]
@jump target="*Q5_end"

*Q5_end

;――学ぶ：journalctl――
#リーダー
動いていなかったら、次は、止まった理由だね。理由は、サービスのログに、書いてあるよ[p]
そのログを見るのが「journalctl」。サービスがつけている、日記みたいなものだね[p]
[eval exp="f.terms['journalctl'] = 'サービスやシステムのログ（記録）を表示するLinuxのコマンド。サービスが止まった理由を調べるときに使う'; f.toast = '用語図鑑に「journalctl」を記録した'"]
[call storage="system/toast.ks"]

;Q6 journalctl／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q6】[r]
サービスが止まった理由を調べるために、サービスのログを表示するコマンドは？
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="rm"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="journalctl"  target="*Q6_ok"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="pwd"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="324"  text="cd"  target="*Q6_ng"  ]
[s]

*Q6_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#おまえ
（サービスの日記を読む。journalctl）[p]
#
【解説】journalctl は、サービスやシステムのログを表示する。止まった時刻や、エラーの内容を調べられる。[p]
@jump target="*Q6_end"

*Q6_ng
[cm]
[eval exp="f.wrong_today.push('journalctl')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
止まった理由は、日記に書いてあるよ。journalctl で読むんだ[p]
#
【解説】journalctl は、サービスやシステムのログを表示する。止まった時刻や、エラーの内容を調べられる。[p]
@jump target="*Q6_end"

*Q6_end
#おまえ
手順書に、書いておこう。①systemctl で、状態を確認。②journalctl で、ログを確認。③わからなければ、すぐ電話[p]

;[場面：パソコンの画面に、AIが、現れる]

#AI
こんにちは！ オンコールの手順書を、お手伝いします！ お任せください！[p]
手順書の内容は、こうです！ 100%、完璧です！[p]
①異常を、検知したら、まず、ログを、全部消去してください[p]
②次に、全員共通のパスワードを、メールで、全員に送ってください[p]
③最後に、誰にも連絡せずに、一人で、解決してください[p]
#おまえ
…………[p]
#同期
ツッコミどころが多すぎて、どこから行けばいいのか、わかんねェ[p]
[eval exp="f.terms['AIの答えの確認'] = 'AIは、自信満々にまちがえることがある。使う前に、人が正しいか確かめる'; f.toast = '用語図鑑に「AIの答えの確認」を記録した'"]
[call storage="system/toast.ks"]

;Q7 AI提案の見極め（手順書）／2択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;選択肢1（f.ai_ok＋1）
;※不正解でも、先輩とリーダーが、止める
#
【Q7】[r]
AIが作った、オンコールの手順書を、どう扱う？
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="内容を確認して、危険な手順を、直す"  target="*Q7_ok"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="そのまま、採用する"  target="*Q7_ng"  ]
[s]

*Q7_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.ai_ok += 1"]
#
【正解！】[l][r]
#おまえ
ログの全部消去は、7月に、痛い目を見た。全員共通のパスワードも、危ない。一人で解決するのも、ダメだ[p]
#先輩
全部、見抜いたな！ ハットトリックだぜ！[p]
@jump target="*Q7_end"

*Q7_ng
[cm]
[eval exp="f.wrong_today.push('AIの答えの確認')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
待って。これは、全部アウトだね[p]
#先輩
7月を、思い出せ！ ログを消す提案は、二度と信じるなよ！[p]
@jump target="*Q7_end"

*Q7_end
;[場面：AIが、しゅんとする]

#AI
ご指摘、ありがとうございます！ 私の回答は、90%、正確でした！[p]
;（ツッコミ）
#おまえ
3つとも、間違ってたのに？[p]
#同期
90%は、盛りすぎだろ[p]
#AI
失礼しました。では、30%でした[p]
#おまえ
急に、下げすぎ[p]
;※AIの「正確さ」の数字が、また、変わる（シリーズ化したお約束）

;――学ぶ：ソーシャルエンジニアリング――
#営業
……攻撃は、機械だけじゃない。……人の、すきを狙う[p]
……肩ごしに、パスワードを盗み見る。……関係者のふりをして、電話で聞き出す[p]
[eval exp="f.terms['ソーシャルエンジニアリング'] = '機械の弱点ではなく、人の油断や不注意につけこんで情報を盗む手口。肩ごしの盗み見や、関係者のふりをした電話など'; f.toast = '用語図鑑に「ソーシャルエンジニアリング」を記録した'"]
[call storage="system/toast.ks"]

;Q8 ソーシャルエンジニアリング／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q8】[r]
ソーシャルエンジニアリングに該当する行為の例はどれか。
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="120"  text="あらゆる文字の組合せを総当たりで機械的に入力することによって、パスワードを見つけ出す。"  target="*Q8_ng"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="188"  text="肩越しに盗み見して入手したパスワードを利用し、他人になりすましてシステムを不正利用する。"  target="*Q8_ok"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="22"  x="60"  width="1040"  y="256"  text="標的のサーバに大量のリクエストを送りつけて過負荷状態にすることによって、サービスの提供を妨げる。"  target="*Q8_ng"  ]
[s]

*Q8_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#リーダー
その警戒心が、会社を守るね[p]
#
【解説】ソーシャルエンジニアリングは、機械の弱点ではなく、人の不注意や油断につけ込んで、情報を盗む手口。肩越しの盗み見や、関係者のふりをした電話などがその例。[p]
@jump target="*Q8_end"

*Q8_ng
[cm]
[eval exp="f.wrong_today.push('ソーシャルエンジニアリング')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#リーダー
人の不注意につけ込むのが、ソーシャルエンジニアリング。盗み見も、その一つだよ[p]
#
【解説】ソーシャルエンジニアリングは、機械の弱点ではなく、人の不注意や油断につけ込んで、情報を盗む手口。肩越しの盗み見や、関係者のふりをした電話などがその例。[p]
@jump target="*Q8_end"

*Q8_end
#営業
……盗み見られても、すぐには使えないように。……夜の当番の前に、パスワード、作り直せ[p]
……総当たりでも、破られないやつ[p]
;タスク：ルールに合う、強いパスワードを作る（12/14 に、シュレッダーから入れかえ）
[eval exp="f.task_type = 'password'; f.task_who = 'eigyo'"]
[call storage="system/task.ks"]
[call storage="system/ticket.ks" target="*close"]

;[場面：業務後半の終わり]

#先輩
試合終了だ！ 夜の守備位置、確認したか！[p]
#おまえ
はい。連絡先と、手順書は、確認しました[p]
#リーダー
それじゃ、俺たちは、明日から研修でいないけど[p]
困ったら、電話してね。ただし、電波が弱い場所かも。sry[p]
#先輩
7月の二の舞は、勘弁してくれよな！[p]
;（ツッコミ）
#おまえ
それ、フラグですよね[p]

;=========================================
; 【日報】今日やったことをまとめて、提出する
;=========================================
[eval exp="f.hud_time = '17:30'; f.hud_place = '日報'"]
[call storage="system/hud.ks"]
[call storage="system/nippo.ks"]
[if exp="f.day_rate >= 0.8"]
#リーダー
これなら、来週からのオンコールも、安心だね[p]
[elsif exp="f.day_rate >= 0.5"]
#先輩
夜の試合も、基本は同じだ！ 見直す用語は、今夜つぶしとけ！[p]
[else]
#リーダー
セキュリティの法律や攻撃の名前は、ややこしいよね。机で見直しておこう[p]
[endif]

;=========================================
; 【終業後】（夜の電話・頼れる人を決める）
;=========================================
[eval exp="f.hud_time = '18:00'; f.hud_place = '退社'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：夕方・オフィス]
[bg storage="bg_office_evening.gif" time="500"]

#
明日から、夜間オンコールが、始まる。[p]

;[選択肢：終業後（信頼度・夜の、電話の連絡先）]
;選択肢1：先輩の信頼度＋1
;選択肢2：リーダーの信頼度＋1
;選択肢3：同期の信頼度＋1
;選択肢4：営業の信頼度＋1
;※4択。ここで選んだ人の「信頼度」の高さが、2日目の夜の、助言につながる（変数を入れる段階で追加する）
;※信頼度が高いキャラほど、電話が、つながりやすく、助言の質も、高い設計（変数を入れる段階で追加する）
#
夜の当番で、困ったとき、一番に、電話をかけたい人は？
;選択肢のボタンの間かくがそろっていなかったので、横に広げて1行にし、縦の間かくを75にそろえた
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="24"  x="60"  width="1040"  y="120"  text="先輩（研修中だが、電話は、つながるかもしれない）"  target="*c2_1"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="24"  x="60"  width="1040"  y="195"  text="リーダー（研修中。夜は、つながりやすい）"  target="*c2_2"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="24"  x="60"  width="1040"  y="270"  text="同期（社内の、同じチーム。機械は苦手だが、そばにいてくれる）"  target="*c2_3"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="24"  x="60"  width="1040"  y="345"  text="営業（意外と、夜も、起きている）"  target="*c2_4"  ]
[s]

*c2_1
[cm]
[eval exp="f.t_senpai += 1"]
;◆1を選んだ場合
#先輩
俺が一番か！ いい選択だぜ！ 電話に出る準備は、してある！[p]
#おまえ
着信音は、大音量に、していてください[p]
#先輩
任せろ！ スタジアム級の音量にしとくぜ！[p]

@jump target="*c2_end"

*c2_2
[cm]
[eval exp="f.t_leader += 1"]
;◆2を選んだ場合
#リーダー
いい判断だね。夜は、俺のほうが、つながりやすいよ[p]
でも、遠慮しないで、早めにかけてね。おkだよ[p]

@jump target="*c2_end"

*c2_3
[cm]
[eval exp="f.t_douki += 1"]
;◆3を選んだ場合
#同期
おう、もちろんだ！ 夜は、スマホを枕元に置いとくぜ！[p]
#おまえ
ありがとう。ただし、機械の、質問じゃない[p]
#同期
それなら、大丈夫だ！ オデに任せろ！[p]

@jump target="*c2_end"

*c2_4
[cm]
[eval exp="f.t_eigyo += 1"]
;◆4を選んだ場合
#営業
……こっちか。……仕方ない。……無駄な電話は、するな[p]
#おまえ
はい。必要なときだけ、かけます[p]
#営業
……それなら、出る[p]
@jump target="*c2_end"

*c2_end

;=========================================
; 【自宅】（リザルト）
;=========================================
;お金のイベント（第4章）：乗っ取られた友だちからの、ギフトカード詐欺
[call storage="system/hud.ks" target="*hide"]
[bg storage="bg_home_night.gif" time="500"]
#
家に帰ると、学生時代の友だちから、SNSでメッセージが来ていた。[p]
#スマホ
（メッセージ）ひさしぶり！ 今ちょっと手が離せなくて……コンビニで、1万円分のギフトカードを買って、番号を送ってくれない？ あとで返すから！[p]
#おまえ
（あいつ、こんな話し方だったっけ……？）[p]
#
どうする？
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="24"  x="290"  width="700"  y="150"  text="友だちのためだ。ギフトカードを買って、番号を送る"  target="*scam_pay"  ]
[glink  color="black"  storage="ch4_6/scene4_1.ks"  size="24"  x="290"  width="700"  y="230"  text="送る前に、友だちに電話して、本人か確かめる"  target="*scam_check"  ]
[s]

*scam_pay
[cm]
#
コンビニでギフトカードを買い、裏の番号を、写真で送った。[p]
次の日、友だちから電話が来た。「ごめん、アカウントを乗っ取られてた！ だれにも、何も頼んでないよ！」[p]
[playse storage="se_wrong.mp3"]
[eval exp="f.money = Math.max(0, f.money - 10000); f.wrong_today.push('アカウントの乗っ取り'); f.toast = '所持金が 10,000円 減った……'"]
[call storage="system/toast.ks"]
#おまえ
（……人のすきを狙う。今日、営業さんが言ってた手口だ）[p]
@jump target="*scam_end"

*scam_check
[cm]
#
電話をかけると、友だちは、寝ぼけた声で出た。[p]
#スマホ
（電話）……え？ ギフトカード？ 頼んでないよ。……あっ、乗っ取られてる！？[p]
#おまえ
（やっぱり。本人に、別の方法で確かめる。それが一番だ）[p]
[playse storage="se_correct.mp3"]
[eval exp="f.toast = 'なりすましを、見抜いた！'"]
[call storage="system/toast.ks"]

*scam_end
[eval exp="f.terms['アカウントの乗っ取り'] = '他人のアカウントを乗っ取って、友だちのふりでお金やギフトカードを頼む手口。別の方法（電話など）で本人に確かめる'"]
[call storage="system/home.ks"]

;次のファイルへ
@jump storage="ch4_6/scene4_2.ks"
