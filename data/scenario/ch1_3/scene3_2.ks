;=========================================
; 第3章 2日目（7月7日）
; 「仕事の1日」の形：朝会 → チケット #0713（ディスクの確認）→ 昼休み → 障害（★キー選択肢：再起動）→ AIの提案 → 日報 → 終業後 → 自宅
; この日の問題：df・du・ps・障害の初動・AIの答えの確認・実行前の確認・障害報告
;   右上に「今の状況」（system/hud.ks）、チケットは system/ticket.ks、タスクは system/task.ks、日報は system/nippo.ks
;=========================================

*start
[cm]
[clearfix]
[start_keyconfig]

;日の始まりの演出
[eval exp="f.tr_date = '7月7日'; f.tr_skip = ''"]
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
第3章 2日目。今日も、暑い。[p]
#同期
おはよう！ 今日は、ドアに勝ったぜ！[p]
;（ツッコミ）
#おまえ
毎日、勝ち負けが、あるんだ[p]

;[場面：オフィスに入る]
[bg storage="bg_office_summer.gif" time="500"]
;[場面：リーダーと先輩が、荷物を持って、出かける準備]

#リーダー
俺と先輩は、今日、お客様のところに出張なんだ[p]
#先輩
夕方まで、戻れないぜ！ 何かあったら、電話してくれ！[p]
#リーダー
ただ、向こうは電波が弱いんだよね。つながらないかもしれない。sry[p]
#おまえ
えっ、大丈夫でしょうか[p]
#リーダー
大丈夫だよ。今日は、静かな一日の……はず。おkだね[p]
#先輩
何も起きないぜ！ 俺が、保証するっス！[p]
#おまえ
（先輩が保証すると、なぜか、不安になる）[p]
;※フラグ。リーダーと先輩が、不在になる状況を作る

;[場面：営業が、顔を出す]

#営業
……そこの。今日の監視当番、お前[p]
#おまえ
えっ、今日ですか[p]
#営業
……リーダーたち、不在。……頼んだ[p]
#おまえ
わかりました[p]
;（小声）
#営業
……お前なら、できる[p]
#おまえ
（珍しく、励まされた）[p]

;[選択肢：1回目（信頼度）]
;選択肢1：同期の信頼度＋1
;選択肢2：営業の信頼度＋1
;※どちらを選んでも、次の場面につながる
#
当番の前に、誰に、声をかける？
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="24"  x="290"  width="700"  y="120"  text="同期に、「今日は、頼むね」と声をかける"  target="*c1_1"  ]
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="24"  x="290"  width="700"  y="195"  text="営業に、「ありがとうございます」と、返事をする"  target="*c1_2"  ]
[s]

*c1_1
[cm]
[eval exp="f.t_douki += 1"]
;◆1を選んだ場合
#同期
おう、任せろ！ オデ、隣で書類やってるからよ！[p]
#おまえ
（今日は、その「任せろ」が、ありがたい）[p]
@jump target="*c1_end"

*c1_2
[cm]
[eval exp="f.t_eigyo += 1"]
;◆2を選んだ場合
#営業
……礼は、いい。……結果で[p]
#おまえ
（短いけど、背中を押された気がする）[p]
;→ 次の場面へ
@jump target="*c1_end"

*c1_end

;――朝会：引き継ぎと、今日のチケット――
[eval exp="f.hud_time = '9:00'; f.hud_place = '朝会'"]
[call storage="system/hud.ks"]
#リーダー
朝会ね。今日は、俺と先輩は、お客さまのところに出張なんだ[p]
引き継ぎは「ディスク使用率が、少しずつ上がってる」。今日のお仕事は1件。何かあったら、電話してね[p]
[eval exp="f.tk_total = 1"]
;=========================================
; 【業務前半】（問題5問）ディスクとプロセスの確認
;=========================================
[eval exp="f.correct_am = 0"]
[eval exp="f.hud_time = '9:30'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：監視画面の前]
[bg storage="bg_monitor.gif" time="500"]

#おまえ
今日は、一人で、監視当番か……[p]
#同期
大丈夫だ。オデも、隣で書類書いてるからよ[p]
#おまえ
ありがとう。心強い[p]
[eval exp="f.tk_no = '#0713'; f.tk_from = '監視システム'; f.tk_title = 'ディスク使用率が、じわじわ上がっている'"]
[call storage="system/ticket.ks" target="*in"]
#リーダー
出張に出る前に、一緒に確認しておこうか。まず、サーバに入ってね[p]
;タスク：サーバに、認証コードでログインする
[eval exp="f.task_type = 'code'; f.task_who = 'leader'"]
[call storage="system/task.ks"]

;――学ぶ：df――
#先輩
ディスクがどれだけ使われてるか見るなら「df」だ！ ロッカー全体の、空き具合が分かるぜ！[p]
[eval exp="f.terms['df'] = 'ディスクの空き容量や使用率を表示するLinuxのコマンド'; f.toast = '用語図鑑に「df」を記録した'"]
[call storage="system/toast.ks"]

;Q1 df／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q1】[r]
ディスクの、使用状況を確認するコマンドは？
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="ls"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="df"  target="*Q1_ok"  ]
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="pwd"  target="*Q1_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="324"  text="cd"  target="*Q1_ng"  ]
[s]

*Q1_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#おまえ
（先輩の声が、頭に響く。『ナイスセーブだぜ！』）[p]
#
【解説】df は、ディスクの空き容量や、使用率を表示する。[p]
@jump target="*Q1_end"

*Q1_ng
[cm]
[eval exp="f.wrong_today.push('df')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#おまえ
（先輩の声が、頭に響く。『df は、ディスクの、d と f だぜ！』）[p]
#
【解説】df は、ディスクの空き容量や、使用率を表示する。[p]
@jump target="*Q1_end"

*Q1_end

;――学ぶ：du――
#先輩
じゃあ、どの荷物がデカいのか？ それを調べるのが「du」！[p]
ロッカーの中の、一個一個のカバンの重さを量る感じだぜ！[p]
[eval exp="f.terms['du'] = 'フォルダやファイルが使っている容量を表示するLinuxのコマンド。何がディスクを圧迫しているか探すときに使う'; f.toast = '用語図鑑に「du」を記録した'"]
[call storage="system/toast.ks"]

;Q2 du／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q2】[r]
特定のフォルダが、どれだけの容量を、使っているかを、確認するコマンドは？
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="mkdir"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="du"  target="*Q2_ok"  ]
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="ls"  target="*Q2_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="324"  text="df"  target="*Q2_ng"  ]
[s]

*Q2_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#おまえ
（du は、使っている量。覚えた）[p]
#
【解説】du は、フォルダやファイルが、使っている容量を表示する。ディスクを圧迫している原因を、探すときに使う。[p]
@jump target="*Q2_end"

*Q2_ng
[cm]
[eval exp="f.wrong_today.push('du')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#おまえ
（du は、使用量の、usage。メモしておこう）[p]
#
【解説】du は、フォルダやファイルが、使っている容量を表示する。ディスクを圧迫している原因を、探すときに使う。[p]
@jump target="*Q2_end"

*Q2_end

;――学ぶ：ps――
#リーダー
サーバの中で、今どんなプログラムが動いているか知りたいときは「ps」だよ[p]
ピッチに、今だれが立ってるかの、メンバー表みたいなものだね[p]
[eval exp="f.terms['ps'] = '今動いているプロセス（実行中のプログラム）の一覧を表示するLinuxのコマンド'; f.toast = '用語図鑑に「ps」を記録した'"]
[call storage="system/toast.ks"]

;Q3 ps／4択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
#
【Q3】[r]
動いている、プロセスの一覧を、確認するコマンドは？
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="ps"  target="*Q3_ok"  ]
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="mv"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="cp"  target="*Q3_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="324"  text="rm"  target="*Q3_ng"  ]
[s]

*Q3_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1; f.correct_am += 1"]
#
【正解！】[l][r]
#おまえ
（プロセスの確認は、ps）[p]
#
【解説】ps は、今動いているプロセス（実行中のプログラム）を、表示する。[p]
@jump target="*Q3_end"

*Q3_ng
[cm]
[eval exp="f.wrong_today.push('ps')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#おまえ
（ps は、プロセス・ステータス。覚えよう）[p]
#
【解説】ps は、今動いているプロセス（実行中のプログラム）を、表示する。[p]
@jump target="*Q3_end"

*Q3_end
#リーダー
最後に、ログの中に、エラーが出てないか見ておいてね[p]
;タスク：ログから、ERROR の行を探す
[eval exp="f.task_type = 'log'; f.task_who = 'leader'"]
[call storage="system/task.ks"]
;お仕事の結果をメモ（次の日の振り返りで、リーダーのセリフが変わる：scene3_3）
[eval exp="f.tc = f.tc || {}; f.tc.log_morning = f.task_last.clean"]
#リーダー
すぐに止まる感じじゃないね。午後、また見ておいて。じゃあ、行ってくるよ[p]

;[場面：業務前半の終わり]

#
昼まで、何も起きなかった。静かな、午前だった。[p]
#同期
何も起きなくて、よかったな[p]
#おまえ
うん。このまま、1日、終わってほしい[p]
;※フラグ。午後に、障害が起きる

;=========================================
; 【昼休み】（先輩の評価）
;=========================================
[eval exp="f.hud_time = '12:00'; f.hud_place = '昼休み'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_easygoing.mp3" restart="false"]

;[場面：社員食堂。先輩は、不在]
[bg storage="bg_cafeteria.gif" time="500"]

#
先輩がいない昼休みは、少し、静かだ。[p]

;▼分岐（午前の正解数 f.correct_am で切り替え）
[if exp="f.correct_am >= 3"]
;◆3問とも正解のとき
#おまえ
（先輩がいたら、『ゴールだぜ！』と、言ってくれたかな）[p]

[elsif exp="f.correct_am >= 2"]
;◆2問正解のとき
#おまえ
（先輩がいたら、『悪くないぜ！』と、言ってくれたかな）[p]

[else]
;◆1問以下のとき
#おまえ
（先輩がいたら、『ドンマイだぜ！』と、言ってくれたかな）[p]
[endif]

;[場面：同期との会話]

#同期
今日は、いつもより静かだな[p]
#おまえ
うん。先輩の声が、ないから[p]
#同期
あ、いつもは、そんなにうるせェのか[p]
#おまえ
今、気づいた[p]
#同期
午後も、頑張ろうぜ。オデは、会議室のプロジェクターの設定をしてくる。大丈夫、オデに任せろ！[p]
#おまえ
わかった。何かあったら、呼んで[p]
;※同期が、別の対応で、席を外す（失敗の条件）

;=========================================
; 【業務後半】（問題5問・障害対応）
;=========================================
[eval exp="f.hud_time = '14:00'; f.hud_place = '業務中'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]

;[場面：午後2時。監視画面の前。主人公が、一人]
[bg storage="bg_monitor.gif" time="500"]

#
午後2時。社内は、静かだ。[p]
;[効果音：アラート音]
[playse storage="se_alarm01.mp3" buf="1" loop="true"]
[playbgm storage="bgm_emergency.mp3" restart="false"]
#おまえ
……え？[p]
;[効果音：アラート音が、連続で鳴り響く]
[playse storage="se_alarm01.mp3" buf="1" loop="true"]
ディスクの使用率が、98%!? サービスが、止まりそうだ[p]
[eval exp="f.hud_time = '14:00'; f.hud_place = '障害対応'"]
[call storage="system/hud.ks"]

[stopse buf="1"]
;[場面：主人公が、先輩に電話をかける]

先輩、先輩！ ディスクが、いっぱいです！[p]
#先輩
…………（雑音）…………[p]
#おまえ
先輩、聞こえますか？[p]
#先輩
…………ああ、新人か、今、電波が、…………ゴー……[p]
;[効果音：電話が、切れる]
;※この効果音のファイルはまだないので、鳴らさない
#おまえ
切れた……[p]
リーダーにも、かけてみよう[p]
;[効果音：呼び出し音。つながらない]
;※この効果音のファイルはまだないので、鳴らさない
だめだ……[p]

#おまえ
（先輩も、リーダーも、つかまらない。ディスクは、99%……）[p]
（落ち着け。……でも、時間がない）[p]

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
一人きりの障害対応。最初に、どうする？
[glink  color="red"  name="key_btn"  storage="ch1_3/scene3_2.ks"  size="24"  x="290"  width="700"  y="120"  text="落ち着いて、状況を確認する"  target="*key_reboot_1"  ]
[glink  color="red"  name="key_btn"  storage="ch1_3/scene3_2.ks"  size="24"  x="290"  width="700"  y="195"  text="とりあえず、再起動ボタンを連打する"  target="*key_reboot_2"  ]
[kanim name="key_btn" keyframe="key_shake" time="150" count="infinite"]
[s]

*key_reboot_1
[cm]
[free_layermode name="key_red" time="300"]
#おまえ
……まずは、深呼吸。何が起きているか、確かめよう[p]
@jump target="*key_reboot_end"

*key_reboot_2
[cm]
[free_layermode name="key_red" time="300"]
#おまえ
再起動だ！ 再起動すれば、だいたい直る！[p]
;信頼度が「高い」（10以上）キャラがいれば、1回だけ止めに来る
@jump target="*key_reboot_stop" cond="Math.max(f.t_senpai, f.t_leader, f.t_eigyo, f.t_douki) >= 10"
;[効果音：ボタンを連打する音]
[playse storage="se_keyboard.mp3" buf="2"]
#
カチカチカチカチカチカチカチカチ。[p]
[stopse buf="2"]
@jump storage="ending/end03.ks"

*key_reboot_stop
;止めに来るのは、いま一番信頼度が高いキャラ
[if exp="f.t_senpai >= Math.max(f.t_leader, f.t_eigyo, f.t_douki)"]
[playse storage="se_phone_ring.mp3"]
#先輩
（電話）新人！ 電波が、戻ったぜ！ ……おい、まさか、再起動を連打しようとしてないか！？[p]
落ち着け！ まずは、状況確認だ！[p]
[elsif exp="f.t_leader >= Math.max(f.t_eigyo, f.t_douki)"]
#リーダー
（チャット）sry、今、気づいた。新人さん、再起動は、最後の手段だよ[p]
まずは、何が起きているか、確かめてね[p]
[elsif exp="f.t_eigyo >= f.t_douki"]
#営業
（たまたま、通りがかって）……そこの。手を、止めろ[p]
……客のシステムだ。……連打するな[p]
[else]
#同期
（プロジェクターの設定から、走って戻ってきた）待て待て！[p]
オデでも、それは、ダメだって、わかるぜ！[p]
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
[glink  color="red"  storage="ch1_3/scene3_2.ks"  size="24"  x="290"  width="700"  y="120"  text="考え直す"  name="key_btn"  target="*key_reboot_back"  ]
[glink  color="red"  storage="ch1_3/scene3_2.ks"  size="24"  x="290"  width="700"  y="195"  text="それでも、進む"  name="key_btn"  target="*key_reboot_go"  ]
[kanim name="key_btn" keyframe="key_shake" time="150" count="infinite"]
[s]

*key_reboot_back
[cm]
[free_layermode name="key_red" time="300"]
#おまえ
（……止めてもらえて、よかった）[p]
@jump target="*key_reboot_1"

*key_reboot_go
[cm]
[free_layermode name="key_red" time="300"]
;[効果音：ボタンを連打する音]
[playse storage="se_keyboard.mp3" buf="2"]
#
カチカチカチカチカチカチカチカチ。[p]
[stopse buf="2"]
@jump storage="ending/end03.ks"

*key_reboot_end

;――学ぶ：障害の初動――
#おまえ
（落ち着け。こういうときは、まず……何が起きてるか、確かめて、書き残すんだった）[p]
[eval exp="f.terms['障害の初動'] = '障害が起きたら、まず今の状況を確かめて、記録を残す。あわてて操作しない'; f.toast = '用語図鑑に「障害の初動」を記録した'"]
[call storage="system/toast.ks"]

;Q4 障害の初動／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;※ここまでは、正解・不正解で、物語は変わらない
#
【Q4】[r]
先輩やリーダーと、連絡が取れない。まず、どうする？
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="誰にも言わず、自分だけで抱え込む"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="何もせず、待つ"  target="*Q4_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="現在の状況を、確認して、記録を残す"  target="*Q4_ok"  ]
[s]

*Q4_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#おまえ
そうだ。まず、状況を、確認しよう[p]
@jump target="*Q4_end"

*Q4_ng
[cm]
[eval exp="f.wrong_today.push('障害の初動')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#おまえ
（慌てすぎだ……落ち着こう）[p]
@jump target="*Q4_end"

*Q4_end
;[場面：主人公が、df と du で、確認する]

#おまえ
df で、使用率を、確認して……[p]
du で、どこが、大きいか、確認して……[p]
ログのフォルダが、すごく大きい[p]
でも、消していいのか、判断できない[p]

;[場面：社長が、血相を変えて入ってくる]

#社長
おい……！ サービスが止まりそうだと、お客様から連絡が来たぜ……！[p]
#おまえ
申し訳ありません、今、対応中です[p]
#社長
リーダーは。先輩は[p]
#おまえ
出張で、連絡が、つながりません[p]
#社長
……ふっ。なら、お前がなんとかしろ。今すぐだ[p]
#おまえ
は、はい[p]
#社長
直るまで、俺はここで見てるぜ……[p]
#おまえ
（社長が、腕を組んで真後ろに立っている。プレッシャーが、すごい）[p]

;[場面：主人公が、AIに相談する]

AI、ディスクが、いっぱいで、サービスが止まりそう。どうすれば、いい？[p]
#AI
お任せください！ 解決方法は、とても簡単です！[p]
ログファイルを、すべて、削除してください！ それで、100%、直ります！[p]
#おまえ
全部、消す……？[p]
#AI
はい！ 『rm -rf /var/log/*』を、実行してください！ これで、完璧です！[p]
#社長
いいか、よく聞け……早く、直せ[p]

;Q5 AI提案の見極め（検証イベント・必ず失敗する設計）／2択
[playse storage="se_quiz_question.mp3"]
;※どちらを選んでも、失敗に進む。点数（f.ai_ok）は、増えない
#
【Q5】[r]
AIの提案を、どうする？
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="そのまま、実行する"  target="*Q5_1"  ]
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="本当に正しいか、確認してから、実行する"  target="*Q5_2"  ]
[s]

*Q5_1
[cm]
;◆1を選んだ場合（そのまま実行）
#おまえ
社長が、見てる……時間もない。AIが、100%と言ってる[p]
……やるしかない[p]
;[効果音：キーボードを叩く音]
[playse storage="se_keyboard.mp3" buf="2"]
;→ 「実行後」へ
@jump target="*Q5_end"

*Q5_2
[cm]
;◆2を選んだ場合（確認する）
#おまえ
ちょっと待って、確認してみよう。AI、本当に、正しい？[p]
#AI
確認しました！ 私の回答は、100%、正しいです！[p]
#おまえ
AIが、自分で、確認しても……[p]
#社長
何を、もたもたしてる……！ 早く、実行しろ！[p]
#おまえ
……はい[p]
;※確認しようとするが、AIが、自分で太鼓判を押す。社長が急かす。結局、実行する
[stopse buf="2"]
;[効果音：キーボードを叩く音]
[playse storage="se_keyboard.mp3" buf="2"]
;→ 「実行後」へ
@jump target="*Q5_end"

*Q5_end

[eval exp="f.terms['実行前の確認'] = 'コマンドを実行する前に、何に・どんな影響があるかを確かめること'; f.toast = '用語図鑑に「実行前の確認」を記録した'"]
[call storage="system/toast.ks"]

;Q6 実行前の確認（失敗の分岐は、変わらない）／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;※すでに実行したあとに、自分でこの問題に答える形。反省の場面。物語は、失敗に進む
#
【Q6】[r]
コマンドを、実行する前に、本来、すべきことは？
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="対象と影響を、確認する"  target="*Q6_ok"  ]
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="実行してから、考える"  target="*Q6_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="何もしなくていい"  target="*Q6_ng"  ]
[s]

*Q6_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#おまえ
（……そうだった。確認を、すべきだった）[p]
@jump target="*Q6_end"

*Q6_ng
[cm]
[eval exp="f.wrong_today.push('実行前の確認')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#おまえ
（……何をやってるんだ、俺は）[p]
@jump target="*Q6_end"

*Q6_end
[stopse buf="2"]
;[場面：実行後。画面が、真っ赤になる]
[bg storage="bg_monitor_alert.gif" time="500"]

;[効果音：ブザー音。大きな警告音]
[playse storage="se_alarm05.mp3"]
#おまえ
え……？[p]
サービスが……止まった……[p]
ログが、なくなったから、アプリが、起動しない……？[p]
#社長
……何を、した[p]
#おまえ
AIの提案どおりに、ログを、全部削除しました[p]
#社長
……全部、消した？[p]
#おまえ
はい[p]
#社長
……バカ野郎ーーーー！！！！[p]
;（戻ってきて）
#同期
どうした？ えっ、何だこれ[p]
#おまえ
……僕が、やった[p]
;[場面：同期が、リーダーに連絡を取る]

#同期
リーダーと先輩に、連絡ついたぜ。今、戻ってきてるって[p]
#社長
……当たり前だ[p]
#同期
あ、あのォ、社長、落ち着いて……[p]
#社長
落ち着いていられるかよ……！ お客様のサービスが、止まってるんだぜ……！[p]
#おまえ
（何も、言えない）[p]

;――学ぶ：障害報告――
#リーダー
……何があったか、ありのまま、話してくれるかな[p]
[eval exp="f.terms['障害報告'] = '自分の操作で障害を起こしたら、何をしたかを、正直にすべて報告する'; f.toast = '用語図鑑に「障害報告」を記録した'"]
[call storage="system/toast.ks"]

;Q7 障害報告／3択
[playse storage="se_quiz_question.mp3"]
[eval exp="f.term_q += 1"]
;※どの答えでも、物語は、正直に報告する方向に進む。ここで、逃げない。それが、立ち直りの、土台になる
#
【Q7】[r]
自分の操作で、障害を起こしてしまった。どう報告する？
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="120"  text="何をしたか、正直に、すべて報告する"  target="*Q7_ok"  ]
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="188"  text="黙っておく"  target="*Q7_ng"  ]
[glink  color="black"  storage="ch1_3/scene3_2.ks"  size="22"  x="60"  width="1040"  y="256"  text="AIのせいだと、言う"  target="*Q7_ng"  ]
[s]

*Q7_ok
[cm]
[playse storage="se_correct.mp3"]
[eval exp="f.term_ok += 1"]
#
【正解！】[l][r]
#おまえ
……正直に、言います。AIの提案どおりに、実行したのは、僕です[p]
@jump target="*Q7_end"

*Q7_ng
[cm]
[eval exp="f.wrong_today.push('障害報告')"]
[playse storage="se_wrong.mp3"]
#
【不正解…】[l][r]
#おまえ
……言い訳は、できない。正直に、報告するしかない[p]
@jump target="*Q7_end"

*Q7_end
;[場面：リーダーと先輩が、戻ってくる]

;[効果音：ドアが、勢いよく開く]
[playse storage="se_hatch_open_close.mp3"]
#リーダー
……何が、あったんだい[p]
#おまえ
……ログを、全部、削除しました。AIが、そう提案して、僕が、実行しました[p]
#先輩
…………[p]
#リーダー
…………[p]
#先輩
新人[p]
#おまえ
……はい[p]
#先輩
…………復旧作業、始めるぞ[p]
;※先輩の、いつもの熱さが、ない。静かに、復旧作業に入る

;=========================================
; 【日報】今日やったことをまとめて、提出する
;=========================================
[eval exp="f.hud_time = '20:00'; f.hud_place = '日報'"]
[call storage="system/hud.ks"]
[call storage="system/nippo.ks"]
[if exp="f.day_rate >= 0.8"]
#
日報に、今日のことを、ありのまま書いた。[p]
書いている間、だれも、話しかけてこなかった。[p]
[elsif exp="f.day_rate >= 0.5"]
#
日報に、今日のことを、ありのまま書いた。[p]
書いている間、だれも、話しかけてこなかった。[p]
[else]
#
日報に、今日のことを、ありのまま書いた。[p]
書いている間、だれも、話しかけてこなかった。[p]
[endif]

;=========================================
; 【終業後】（固定イベント）
;=========================================
[eval exp="f.hud_time = '21:00'; f.hud_place = '退社'"]
[call storage="system/hud.ks"]
[playbgm storage="bgm_daily.mp3" html5="true" restart="false"]
;※この日は、選択肢なし。誰と過ごすかを選べない

;[場面：夜の、オフィス。復旧作業が、ようやく終わる]
[bg storage="bg_office_night.gif" time="500"]

#
復旧に、5時間かかった。[p]
みんなが、静かに、帰っていく。[p]
誰も、主人公に、声をかけなかった。[p]

;[場面：同期だけが、残っている]

#同期
……お疲れ[p]
#おまえ
…………[p]
#同期
何も、言わなくていいぜ[p]
#おまえ
……ごめん[p]
#同期
おう。わかってる[p]
……オデ、先に帰るな[p]
#おまえ
うん[p]
;※同期は、慰めの言葉を、かけない。今日は、そっとしておく

;=========================================
; 【自宅】（リザルト）
;=========================================
[call storage="system/home.ks"]

;次のファイルへ
@jump storage="ch1_3/scene3_3.ks"
