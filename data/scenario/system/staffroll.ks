;=========================================
; スタッフロール（下から上へ文字が流れる）。エンディングのあと（after_end.ks・review.ks）から来て、終わるとタイトルへ
;   流れ終わったら、少し間をあけて、真ん中に「本日の業務は、以上です。」（LAST_WORDS）を出して終わる
;   クリック（押しているあいだ）… 速く流れる　　右下の「スキップ」… すぐ最後の一言へ
;
; ★ 中身は下の CREDITS を書きかえる（1行ずつ。'' は空行）
;   '!…' … 大きな文字（タイトル）　　'#…' … 見出し（担当）　　'~…' … 小さな注記　　それ以外 … 名前など
;   外部顧問の名前を出すときは、SHOW_ADVISORS を true にする（false のときは「（ないしょ）」と出る）
;=========================================
*start
[cm]
[clearfix]
[call storage="system/hud.ks" target="*hide"]
[hidemenubutton]
[layopt layer="message0" visible="false"]
[bg storage="bg_black.png" time="800"]
[playbgm storage="bgm_easygoing.mp3" loop="true"]

[iscript]
var SHOW_ADVISORS = false;   // 外部顧問の名前を出すか（あとで決める）
var CREDITS = [
  '!ハンサムカンパニー',
  '',
  '',
  '#リーダー',
  'おにづか',
  '~（担当：あとで書く）',
  '',
  '#部下',
  'うらの',
  '~（担当：あとで書く）',
  '',
  '#外部顧問'
].concat(SHOW_ADVISORS ? ['だけした', 'かねやま'] : ['（ないしょ）']).concat([
  '',
  '#使ったもの',
  'TyranoScript',
  'フリー素材のみなさま',
  ''
]);
//流れ終わったあと、真ん中に出す一言
var LAST_WORDS = '本日の業務は、以上です。<br>おつかれさまでした。';
var html = CREDITS.map(function (s) {
  if (s === '') return '<div style="height:48px"></div>';
  if (s.charAt(0) === '#') return '<div style="margin-top:8px;font-size:22px;color:#e2c48a;letter-spacing:0.1em">' + s.slice(1) + '</div>';
  if (s.charAt(0) === '~') return '<div style="font-size:18px;color:#8a92aa;margin:2px 0 4px">' + s.slice(1) + '</div>';
  if (s.charAt(0) === '!') return '<div style="font-size:40px;font-weight:bold;color:#ffffff;margin:24px 0">' + s.slice(1) + '</div>';
  return '<div style="font-size:28px;color:#fdf6e3;margin:6px 0">' + s + '</div>';
}).join('');

//流す箱（ゲームの画面の上に重ねる）
var $base = $('#tyrano_base');
$('#staffroll').remove();
var $box = $('<div id="staffroll"></div>').css({ position: 'absolute', left: 0, top: 0, width: '1280px', height: '720px', overflow: 'hidden', zIndex: 100000, cursor: 'pointer' });
var $roll = $('<div></div>').css({ position: 'absolute', left: 0, top: 0, width: '1280px', textAlign: 'center', fontFamily: 'Quicksand, "游ゴシック体", "Yu Gothic", YuGothic, "Hiragino Kaku Gothic Pro", Meiryo, sans-serif', lineHeight: 1.4 }).html(html);
var $skip = $('<div>スキップ</div>').css({ position: 'absolute', right: '24px', bottom: '20px', padding: '6px 18px', fontSize: '18px', color: '#9aa4c0', border: '1px solid #4a5068', borderRadius: '6px', background: 'rgba(0,0,0,0.5)', zIndex: 2 });
$box.append($roll).append($skip);
$base.append($box);

//下（画面の外）から上（画面の外）まで流す。1秒に 50px
var h = $roll.outerHeight();
var anim = $roll[0].animate([{ transform: 'translateY(720px)' }, { transform: 'translateY(' + (-h) + 'px)' }], { duration: (720 + h) / 50 * 1000, easing: 'linear', fill: 'forwards' });
var done = false;
function end() {
  $box.fadeOut(800, function () { $box.remove(); });
  TYRANO.kag.ftag.startTag('jump', { storage: 'system/staffroll.ks', target: '*end' });
}
//流れ終わった（またはスキップした）ら、少し間をあけて、真ん中に最後の一言を出す
function finish() {
  if (done) return; done = true;
  anim.cancel(); $roll.hide(); $skip.hide();
  var $last = $('<div></div>').css({ position: 'absolute', left: 0, top: 0, width: '1280px', height: '720px', display: 'flex', alignItems: 'center', justifyContent: 'center',
    textAlign: 'center', fontSize: '34px', lineHeight: 1.8, color: '#fdf6e3', fontFamily: $roll.css('font-family'), opacity: 0 }).html(LAST_WORDS);
  $box.append($last);
  setTimeout(function () { $last.animate({ opacity: 1 }, 1200); }, 1200);
  setTimeout(end, 1200 + 1200 + 3500);
}
anim.onfinish = finish;
$box.on('mousedown touchstart', function () { anim.playbackRate = 6; });
$box.on('mouseup mouseleave touchend', function () { anim.playbackRate = 1; });
$skip.on('mousedown touchstart', function (e) { e.stopPropagation(); finish(); });
[endscript]
[s]

*end
[fadeoutbgm time="1500"]
[wait time="1600"]
@jump storage="title.ks"
