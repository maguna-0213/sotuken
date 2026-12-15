/*
 * 画面の重なりよけ・選択肢の位置そろえ（first.ks で読みこむ）
 *
 * 1. 選択肢（glink）が出たら、右上のチケットのカード（ticket.ks）をすぐ消す。
 *    カードは約2.4秒で自然に消えるが、チケットが届いてすぐ選択肢が出る場面では、選択肢の文字にかぶってしまうため。
 *
 * 2. 選択肢を、画面の真ん中にそろえる。
 *    glink の width には左右のすき間（約2文字分）が入らないので、x と width で真ん中に置いたつもりでも、
 *    実際のボタンは少し右（約47px）にずれる。
 *    同じ高さに並んだボタンを1つの「行」として、行の真ん中が画面の真ん中から 100px 以内なら、真ん中に動かす。
 *    （わざと左や右に寄せて置いたボタンは、100px より離れているので動かさない。横に動かすだけで、大きさは変えない）
 *
 * 3. 選択肢が画面のいちばん上（y=100 より上）まで来る場面では、左上のお知らせ（toast.ks）を隠す。
 *
 * 4. 縦に並んだ選択肢の、ボタンとボタンのすき間をそろえる。
 *    選択肢の文が長いと、パソコンの文字の形によって、ボタンが1行になったり2行になったりする。
 *    y を決め打ちにしていると、そのせいですき間がふぞろいになるので、実際のボタンの高さを測って、同じすき間で並べ直す。
 *    ・1列に3つ以上並んでいるときだけ（横に並んだボタンや、2つだけのときは、そのまま）
 *    ・すき間が 40px より大きい所があるときは、わざと離して置いたもの（「もどる」など）なので、そのまま
 *    ・並べ直すとメッセージ欄にかかるときは、すき間をせまくする。それでもかかるなら、そのまま
 */
(function () {
  if (window.__uiGuardReady) return;
  window.__uiGuardReady = true;
  var GAME_W = 1280, NEAR = 100, EDGE = 8;

  function hideTicketCard() {
    var cards = document.querySelectorAll('.ticket_card:not(.ticket_gone)');
    for (var i = 0; i < cards.length; i++) cards[i].classList.add('ticket_gone');
  }

  function centerRows(btns) {
    //元の位置（x）を覚えておく（何回呼ばれても、同じ結果になるように）
    var items = [];
    for (var i = 0; i < btns.length; i++) {
      var b = btns[i];
      if (b.dataset.x0 === undefined) {
        var x = parseFloat(b.style.left);
        if (isNaN(x)) continue;          // 位置を指定していない選択肢は、さわらない
        b.dataset.x0 = x;
      }
      items.push({ el: b, x: parseFloat(b.dataset.x0), w: b.offsetWidth, top: b.offsetTop, h: b.offsetHeight });
    }
    //縦の位置が重なるボタンを、同じ「行」にまとめる
    var rows = [];
    items.forEach(function (it) {
      var row = rows.filter(function (r) { return it.top < r.bottom && it.top + it.h > r.top; })[0];
      if (row) { row.items.push(it); row.top = Math.min(row.top, it.top); row.bottom = Math.max(row.bottom, it.top + it.h); }
      else rows.push({ items: [it], top: it.top, bottom: it.top + it.h });
    });
    rows.forEach(function (r) {
      var left = Math.min.apply(null, r.items.map(function (it) { return it.x; }));
      var right = Math.max.apply(null, r.items.map(function (it) { return it.x + it.w; }));
      var d = Math.round(GAME_W / 2 - (left + right) / 2);
      var ok = Math.abs(d) <= NEAR && left + d >= EDGE && right + d <= GAME_W - EDGE;
      r.items.forEach(function (it) { it.el.style.left = (it.x + (ok ? d : 0)) + 'px'; });
    });
  }

  //縦に並んだ選択肢のすき間をそろえる（4.）
  var GAP_MIN = 10, GAP_MAX = 22, GAP_SEPARATE = 40;
  function evenColumn(btns) {
    var items = [];
    for (var i = 0; i < btns.length; i++) {
      var b = btns[i];
      if (b.dataset.y0 === undefined) {
        var y = parseFloat(b.style.top);
        if (isNaN(y)) return;
        b.dataset.y0 = y;
      }
      items.push({ el: b, y: parseFloat(b.dataset.y0), h: b.offsetHeight });
    }
    var reset = function () { items.forEach(function (it) { it.el.style.top = it.y + 'px'; }); };
    items.sort(function (a, b) { return a.y - b.y; });
    if (items.length < 3) return reset();
    //元のすき間。横に並んでいる（重なる高さにある）ボタンがあれば、さわらない
    var gaps = [];
    for (var k = 1; k < items.length; k++) {
      var g = items[k].y - (items[k - 1].y + items[k - 1].h);
      if (items[k].y < items[k - 1].y + items[k - 1].h * 0.5) return reset();
      gaps.push(g);
    }
    if (Math.max.apply(null, gaps) > GAP_SEPARATE) return reset();
    if (Math.max.apply(null, gaps) - Math.min.apply(null, gaps) <= 6 && Math.min.apply(null, gaps) >= 4) return reset();
    var sorted = gaps.slice().sort(function (a, b) { return a - b; });
    var gap = Math.max(GAP_MIN, Math.min(GAP_MAX, sorted[Math.floor(sorted.length / 2)]));
    //メッセージ欄の上の端（見えているときだけ）より上に収める
    var limit = 720, mo = document.querySelector('.message0_fore .message_outer'), base = document.getElementById('tyrano_base');
    if (mo && base && mo.offsetParent !== null) {
      var br = base.getBoundingClientRect(), mr = mo.getBoundingClientRect(), sc = br.height / 720 || 1;
      limit = (mr.top - br.top) / sc - 6;
    }
    var sumH = items.reduce(function (s, it) { return s + it.h; }, 0), top0 = items[0].y;
    if (top0 + sumH + gap * (items.length - 1) > limit) gap = Math.floor((limit - top0 - sumH) / (items.length - 1));
    if (gap < 4) return reset();
    var y2 = top0;
    items.forEach(function (it) { it.el.style.top = y2 + 'px'; y2 += it.h + gap; });
  }

  //選択肢が上のほうまで来ているときは、左上のお知らせを隠す（選択肢が消えたら、また出す）
  var TOAST_BOTTOM = 100;
  function toastGuard(btns) {
    var box = document.querySelector('.toast_box');
    if (!box) return;
    var high = false;
    for (var i = 0; i < btns.length; i++) if (btns[i].offsetTop < TOAST_BOTTOM) high = true;
    box.classList.toggle('under_glinks', high);
  }

  function check() {
    var btns = document.querySelectorAll('.glink_button');
    toastGuard(btns);
    if (!btns.length) return;
    hideTicketCard();
    centerRows(btns);
    evenColumn(btns);
  }

  function start() {
    var base = document.getElementById('tyrano_base');
    if (!base) return setTimeout(start, 300);
    new MutationObserver(check).observe(base, { childList: true, subtree: true });
  }
  start();
})();
