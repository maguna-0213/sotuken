;=========================================
; 用語図鑑（タイトル画面の「用語図鑑」から来る）
; これまでのプレイで覚えた用語を、セーブデータに関係なく全部見られる。
;
; 使う変数
;   sf.terms … 覚えた用語（{ 用語: 説明 }）。sf はシステム変数なので、最初からやり直しても消えない
;              ゲーム中に用語を覚えると、toast.ks が f.terms（そのセーブの図鑑）から写しておく
;   ZUKAN_ALL … ゲームに出てくる用語の数（シナリオの f.terms['…'] の種類の数）。用語を増やしたら、ここも直す
;=========================================
*start
[cm]
[clearfix]
[bg storage="bg_black.png" time="300"]
[layopt layer="2" visible="true"]

;用語を、1ページ10個ずつに分ける
[iscript]
var ZUKAN_ALL = 115;
var terms = sf.terms || {};
var keys = Object.keys(terms);
tf.zk_head = '覚えた用語　' + keys.length + ' / ' + ZUKAN_ALL;
tf.zk_pages = [];
for (var i = 0; i < keys.length; i += 10) {
  tf.zk_pages.push(keys.slice(i, i + 10).map(function (k) {
    return '<b>' + k + '</b>　<span style="color:#b8c0d8">' + terms[k] + '</span>';
  }).join('<br>'));
}
if (tf.zk_pages.length === 0) tf.zk_pages.push('まだ、覚えた用語はありません。<br><br>ゲームを進めると、ここに用語がたまっていきます。');
tf.zk_page = 0;
[endscript]

*show
[cm]
[free layer="2" name="zk_text"]
[ptext layer="2" name="zk_text" x="0" y="24" width="1280" align="center" size="34" bold="true" color="0xe2c48a" text="用語図鑑"]
[ptext layer="2" name="zk_text" x="0" y="74" width="1280" align="center" size="20" color="0x9aa4c0" text="&tf.zk_head + '　（' + (tf.zk_page + 1) + ' / ' + tf.zk_pages.length + ' ページ）'"]
[ptext layer="2" name="zk_text" x="80" y="120" width="1120" size="19" color="0xfdf6e3" text="&tf.zk_pages[tf.zk_page]"]
[glink  color="black"  storage="system/zukan.ks"  size="22"  x="150"  width="260"  y="630"  text="前のページ"  target="*prev"  cond="tf.zk_page > 0"  ]
[glink  color="black"  storage="system/zukan.ks"  size="22"  x="510"  width="260"  y="630"  text="タイトルにもどる"  target="*back"  ]
[glink  color="black"  storage="system/zukan.ks"  size="22"  x="870"  width="260"  y="630"  text="次のページ"  target="*next"  cond="tf.zk_page < tf.zk_pages.length - 1"  ]
[s]

*prev
[eval exp="tf.zk_page -= 1"]
@jump target="*show"

*next
[eval exp="tf.zk_page += 1"]
@jump target="*show"

*back
[cm]
[free layer="2" name="zk_text"]
@jump storage="title.ks"
