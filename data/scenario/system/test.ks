;=========================================
; 腕だめしテスト（10問・4択）
; ゲームを始める前（pre）と、エンディングのあと（post）に、同じ問題を出して、どれだけ伸びたかをはかる。
; その場では正解を出さない（エンディングのあとの成績表で、まとめて出す）。
;
; 来かた（[call] ではなく [jump] で来て、[jump] で戻る）
;   [eval exp="f.test_kind = 'pre'; f.test_next = 'ch1_3/scene1_1.ks'; f.test_next_target = ''"]
;   [jump storage="system/test.ks" target="*offer"]   … 「受ける／とばす」を聞いてから
;   [jump storage="system/test.ks"]                   … すぐに始める
;
; 結果（終わると f.test_next / f.test_next_target へ戻る）
;   f.test_pre / f.test_post … { score: 正解数, ans: [選んだ番号, ...] }。とばしたときは null
;   sf.test_log              … これまでの結果の記録（研究のデータ用。セーブデータとは別に残る）[{ kind, score, date }, ...]
;
; 問題は *start の TEST（tf.TEST）。a は正解の番号（0〜3）、topic は成績表に出す短い名前
;=========================================

;---------------------------------------
; 受けるか、とばすかを聞く
;---------------------------------------
*offer
[cm]
[clearfix]
[call storage="system/hud.ks" target="*hide"]
[hidemenubutton]
[layopt layer="message0" visible="false"]
[bg storage="bg_black.png" time="300"]
[layopt layer="2" visible="true"]
[free layer="2" name="test_text"]
[iscript]
tf.test_title = f.test_kind === 'pre' ? 'はじめる前に、腕だめしテスト' : '最後に、もう一度 腕だめしテスト';
tf.test_lead = f.test_kind === 'pre'
  ? 'いまの実力をはかる、10問のテストです。<br>わからない問題があっても大丈夫。エンディングのあとで、同じ問題にもう一度挑戦できます。'
  : (f.test_pre ? 'はじめる前と同じ10問です。どれだけ伸びたか、確かめてみよう。' : '10問のテストです。物語で覚えた用語を、確かめてみよう。');
[endscript]
[ptext layer="2" name="test_text" x="0" y="170" width="1280" align="center" size="38" bold="true" color="0xe2c48a" text="&tf.test_title"]
[ptext layer="2" name="test_text" x="190" y="260" width="900" align="center" size="24" color="0xfdf6e3" text="&tf.test_lead"]
[glink  color="black"  storage="system/test.ks"  size="26"  x="330"  width="280"  y="440"  text="受ける"  target="*start"  ]
[glink  color="black"  storage="system/test.ks"  size="26"  x="670"  width="280"  y="440"  text="とばす"  target="*skip"  ]
[s]

*skip
[cm]
[free layer="2" name="test_text"]
[eval exp="if (f.test_kind === 'pre') f.test_pre = null; else f.test_post = null"]
@jump target="*back"

;---------------------------------------
; テストの本体
;---------------------------------------
*start
[cm]
[clearfix]
[hidemenubutton]
[layopt layer="message0" visible="false"]
[bg storage="bg_black.png" time="200"]
[layopt layer="2" visible="true"]
[iscript]
tf.TEST = [
  { topic: 'メモリとストレージ', q: 'パソコンの電源を切ると、中身が消えてしまうのはどれ？',
    c: ['SSD（ストレージ）', 'メモリ', 'USBメモリ', 'クラウドストレージ'], a: 1 },
  { topic: 'DNS', q: '「www.example.com」のような名前を、IPアドレスに変える仕組みは？',
    c: ['VPN', 'LAN', 'DNS', 'SLA'], a: 2 },
  { topic: 'スミッシング', q: '宅配業者を名乗るSMS（ショートメッセージ）のリンクから、にせのサイトでIDとパスワードを入力させる手口は？',
    c: ['スミッシング', 'DoS攻撃', 'ランサムウェア', 'SQLインジェクション'], a: 0 },
  { topic: '二要素認証', q: 'パスワードに加えて、スマホに届く番号でも確かめてからログインする仕組みは？',
    c: ['ファイアウォール', 'アクセス制御', '最小権限の原則', '二要素認証'], a: 3 },
  { topic: 'rm コマンド', q: 'Linuxで、ファイルを消すコマンドはどれ？（ゴミ箱を通らないので、元に戻せない）',
    c: ['ls', 'rm', 'cd', 'pwd'], a: 1 },
  { topic: '最小権限の原則', q: '仕事に必要な、いちばん小さな権限だけを渡す考え方は？',
    c: ['最小権限の原則', '二要素認証', '変更管理', 'PDCAサイクル'], a: 0 },
  { topic: 'ランサムウェア', q: 'ファイルを勝手に暗号化して使えなくし、「元に戻してほしければ、お金を払え」と要求するものは？',
    c: ['フィッシング', 'サポート詐欺', 'ランサムウェア', 'DoS攻撃'], a: 2 },
  { topic: 'バックアップの保管場所', q: 'バックアップの置き場所として、いちばんよいのはどれ？',
    c: ['元のデータと同じサーバ', '同じ部屋の、別のパソコン', '社員の私物のUSBメモリ', '元のデータと、離れた場所'], a: 3 },
  { topic: '可用性', q: '情報セキュリティで、「使いたいときに、いつでも使える状態であること」を何という？',
    c: ['機密性', '可用性', '完全性', '真正性'], a: 1 },
  { topic: 'SQLインジェクション', q: 'Webの入力欄に、悪意のある文を入力して、データベースのデータを不正に取り出す攻撃は？',
    c: ['総当たり攻撃', '標的型攻撃メール', 'DoS攻撃', 'SQLインジェクション'], a: 3 }
];
f.test_i = 0;
f.test_ans = [];
[endscript]

*q
[cm]
[free layer="2" name="test_text"]
[iscript]
var Q = tf.TEST[f.test_i];
tf.tq_head = '腕だめしテスト　第' + (f.test_i + 1) + '問 / ' + tf.TEST.length;
tf.tq_text = Q.q;
tf.tq_c = Q.c.map(function (s, i) { return ['A', 'B', 'C', 'D'][i] + '．' + s; });
[endscript]
[ptext layer="2" name="test_text" x="0" y="40" width="1280" align="center" size="24" color="0x9aa4c0" text="&tf.tq_head"]
[ptext layer="2" name="test_text" x="140" y="110" width="1000" align="center" size="30" bold="true" color="0xfdf6e3" text="&tf.tq_text"]
[glink  color="black"  storage="system/test.ks"  size="24"  x="290"  width="700"  y="290"  text="&tf.tq_c[0]"  target="*pick"  exp="f.test_ans.push(0)"  ]
[glink  color="black"  storage="system/test.ks"  size="24"  x="290"  width="700"  y="380"  text="&tf.tq_c[1]"  target="*pick"  exp="f.test_ans.push(1)"  ]
[glink  color="black"  storage="system/test.ks"  size="24"  x="290"  width="700"  y="470"  text="&tf.tq_c[2]"  target="*pick"  exp="f.test_ans.push(2)"  ]
[glink  color="black"  storage="system/test.ks"  size="24"  x="290"  width="700"  y="560"  text="&tf.tq_c[3]"  target="*pick"  exp="f.test_ans.push(3)"  ]
[s]

*pick
[eval exp="f.test_i += 1"]
[jump target="*q" cond="f.test_i < tf.TEST.length"]

;採点して、結果を残す
[iscript]
var score = 0;
tf.TEST.forEach(function (Q, i) { if (f.test_ans[i] === Q.a) score++; });
var r = { score: score, ans: f.test_ans.slice() };
if (f.test_kind === 'pre') f.test_pre = r; else f.test_post = r;
//問題の名前と正解も残しておく（成績表で使う）
f.test_topics = tf.TEST.map(function (Q) { return Q.topic; });
f.test_answers = tf.TEST.map(function (Q) { return Q.a; });
sf.test_log = sf.test_log || [];
sf.test_log.push({ kind: f.test_kind, score: score, date: new Date().toISOString().slice(0, 16).replace('T', ' ') });
tf.test_done = f.test_kind === 'pre'
  ? 'テスト終了！　' + score + ' / ' + tf.TEST.length + ' 問正解<br><br>答え合わせは、エンディングのあとで。<br>物語の中で、用語を覚えていこう。'
  : 'テスト終了！　' + score + ' / ' + tf.TEST.length + ' 問正解';
[endscript]
[cm]
[free layer="2" name="test_text"]
[ptext layer="2" name="test_text" x="140" y="220" width="1000" align="center" size="32" color="0xfdf6e3" text="&tf.test_done"]
[glink  color="black"  storage="system/test.ks"  size="26"  x="490"  width="300"  y="520"  text="つぎへ"  target="*back"  ]
[s]

;---------------------------------------
; 来たところへ戻る
;---------------------------------------
*back
[cm]
[free layer="2" name="test_text"]
[if exp="f.test_next_target"]
[jump storage="&f.test_next" target="&f.test_next_target"]
[else]
[jump storage="&f.test_next"]
[endif]
