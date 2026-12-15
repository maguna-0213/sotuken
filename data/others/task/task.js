/* =========================================================
   仕事のタスク（手を動かす小さなミニゲーム）
   - 1回 10〜30秒で終わる。失敗しても、やり直せばいいだけ
   - 画面の真ん中にパネルを出して遊ぶ。終わったら onDone が呼ばれる
   - 見た目は task.css

   シナリオからの呼び方（system/task.ks）
     TaskGame.open({ type: "wires", variant: 1, onDone: function (r) { ... } });   // variant は、同じ種類で中身を変えるとき（phish）
     r = { type, time: かかった秒数, skipped: スキップしたか, error: エラーで止まったか, miss: まちがえた回数 }

   タスクの種類（type）
     wires    … LANケーブルをつなぐ（同じ色のポートへドラッグ）
     card     … 社員証をかざす（ちょうどいい速さでスワイプ）
     code     … 認証コードを入れる（スマホの6桁をテンキーで）
     mail     … 宛先を振り分ける（TO・CC・BCC へドラッグ）
     files    … ファイルを片付ける（正しいフォルダかゴミ箱へドラッグ）
     cloud    … 研修資料をクラウドの正しいフォルダへ置く（files の仲間）
     update   … アップデートを見守る（失敗したパソコンだけ、やり直す）
     log      … ログからエラーの行を探す（赤い行をクリック）
     shredder … 個人情報の書類をシュレッダーへ、ほかは棚へ
     coffee   … コーヒーを入れる（光ったボタンを、同じ順に押す）
     parts    … パソコンの部品をはめる（CPU・メモリ・SSD を、正しい場所へドラッグ）
     terminal … 黒い画面にコマンドを打つ（pwd・cd・ls）
     phish    … あやしいメールの、おかしなところを3つクリック（variant 1：フィッシング／2：標的型攻撃）
     perm     … 顧客データベースの権限を決める（最小権限。人を「編集・見るだけ・さわれない」へ）
     password … ルールに合う、強いパスワードを作る
     graph    … 監視のグラフが、赤い線を超えた瞬間に「異常あり！」を押す
   ========================================================= */
(function () {
  "use strict";
  if (window.TaskGame) return; // 2回読み込まれても、1回分だけ

  var T = null; // 開いているタスクの状態

  // ---------------------------------------------------------
  // 共通の部品
  // ---------------------------------------------------------
  function el(tag, cls, parent, html) {
    var e = document.createElement(tag);
    if (cls) e.className = cls;
    if (html !== undefined) e.innerHTML = html;
    if (parent) parent.appendChild(e);
    return e;
  }
  function shuffle(a) {
    for (var i = a.length - 1; i > 0; i--) { var j = Math.floor(Math.random() * (i + 1)); var t = a[i]; a[i] = a[j]; a[j] = t; }
    return a;
  }
  // ゲーム画面は拡大・縮小されているので、マウスの位置を「パネルの中の座標」に直す
  function local(e, box) {
    var r = box.getBoundingClientRect(), sx = r.width / box.offsetWidth, sy = r.height / box.offsetHeight;
    var p = e.touches ? e.touches[0] : e;
    return { x: (p.clientX - r.left) / sx, y: (p.clientY - r.top) / sy };
  }
  function hit(e, target) {
    var r = target.getBoundingClientRect(), p = e.changedTouches ? e.changedTouches[0] : e;
    return p.clientX >= r.left && p.clientX <= r.right && p.clientY >= r.top && p.clientY <= r.bottom;
  }
  function vol() {
    var c = (window.TYRANO && TYRANO.kag && TYRANO.kag.config) || {}, v = parseInt(c.defaultSeVolume, 10);
    return isNaN(v) ? 1 : Math.max(0, Math.min(1, v / 100));
  }
  function se(file) {
    try { var a = new Audio("./data/sound/" + file); a.volume = 0.6 * vol(); a.play().catch(function () {}); } catch (e) {}
  }
  function say(s, bad) {
    if (!T) return;
    T.msg.innerHTML = s;
    T.msg.className = "task_msg" + (bad ? " bad" : "");
  }
  // ミスを1回数える（結果の miss に入る）
  function addMiss() {
    if (T) T.miss += 1;
  }
  // まちがえたとき：ゆらして、音を鳴らして、ミスを数える
  function shake(node) {
    node.classList.remove("task_shake"); void node.offsetWidth; node.classList.add("task_shake");
    se("se_wrong.mp3");
    addMiss();
  }
  // ドラッグ：つかんだ物をマウスについてこさせ、離したところで onDrop(落とした先) を呼ぶ
  function draggable(node, targets, onDrop) {
    function down(e) {
      e.preventDefault(); e.stopPropagation();
      var start = local(e, T.area), ox = node.offsetLeft, oy = node.offsetTop;
      node.classList.add("dragging");
      function move(ev) {
        var p = local(ev, T.area);
        node.style.left = (ox + p.x - start.x) + "px"; node.style.top = (oy + p.y - start.y) + "px";
      }
      function up(ev) {
        document.removeEventListener("mousemove", move); document.removeEventListener("mouseup", up);
        document.removeEventListener("touchmove", move); document.removeEventListener("touchend", up);
        node.classList.remove("dragging");
        var dropped = null;
        for (var i = 0; i < targets.length; i++) if (hit(ev, targets[i])) { dropped = targets[i]; break; }
        guard(function () {
          if (!onDrop(dropped)) { node.style.left = ox + "px"; node.style.top = oy + "px"; } // だめなら元の場所へ
        })();
      }
      document.addEventListener("mousemove", move); document.addEventListener("mouseup", up);
      document.addEventListener("touchmove", move, { passive: false }); document.addEventListener("touchend", up);
    }
    node.addEventListener("mousedown", guard(down));
    node.addEventListener("touchstart", guard(down), { passive: false });
  }

  // ---------------------------------------------------------
  // タスクの中身
  //   それぞれ build(area) で画面を作り、終わったら finish() を呼ぶ
  // ---------------------------------------------------------
  var TASKS = {};

  // ---- LANケーブルをつなぐ ----
  TASKS.wires = {
    title: "LANケーブルをつなぐ",
    help: "左のケーブルを、同じ色のポートまでドラッグしよう",
    build: function (area) {
      var colors = ["#e04848", "#3a7ae0", "#e0c040", "#40b060"];
      var right = shuffle(colors.slice());
      var svg = document.createElementNS("http://www.w3.org/2000/svg", "svg");
      svg.setAttribute("class", "task_wire_svg"); area.appendChild(svg);
      var done = 0, ports = [];
      right.forEach(function (c, i) {
        var p = el("div", "task_port", area); p.style.top = (60 + i * 90) + "px"; p.style.right = "70px"; p.style.background = c; p.dataset.color = c;
        ports.push(p);
      });
      colors.forEach(function (c, i) {
        var plug = el("div", "task_plug", area); plug.style.top = (60 + i * 90) + "px"; plug.style.left = "70px"; plug.style.background = c;
        var line = document.createElementNS("http://www.w3.org/2000/svg", "line");
        line.setAttribute("stroke", c); line.setAttribute("stroke-width", "14"); line.setAttribute("stroke-linecap", "round");
        svg.appendChild(line);
        var sx = 70 + 28, sy = 60 + i * 90 + 24;
        function draw() { line.setAttribute("x1", sx); line.setAttribute("y1", sy); line.setAttribute("x2", plug.offsetLeft + 24); line.setAttribute("y2", plug.offsetTop + 24); }
        draw();
        var stub = el("div", "task_plug_base", area); stub.style.top = (60 + i * 90) + "px"; stub.style.left = "40px"; stub.style.background = c;
        plug.addEventListener("mousemove", draw);
        var obs = setInterval(function () { if (!T) clearInterval(obs); else draw(); }, 30);
        draggable(plug, ports, function (port) {
          if (!port) return false;
          if (port.dataset.color !== c) { shake(port); say("色が、ちがうみたいだ", true); return false; }
          plug.style.left = (port.offsetLeft - 22) + "px"; plug.style.top = port.offsetTop + "px";
          plug.classList.add("fixed"); port.classList.add("ok"); se("se_piko.mp3");
          if (++done === colors.length) finish();
          return true;
        });
      });
    }
  };

  // ---- 社員証をかざす ----
  TASKS.card = {
    title: "社員証をかざす",
    help: "カードを右へスワイプしよう。速すぎても、遅すぎてもだめ",
    build: function (area) {
      var reader = el("div", "task_reader", area, "<span>カードリーダー</span>");
      var lamp = el("div", "task_reader_lamp", reader);
      var card = el("div", "task_card", area, "<b>社員証</b><br>運用チーム　新人");
      var t0 = 0, sx = 0;
      function down(e) {
        e.preventDefault(); t0 = Date.now(); sx = local(e, area).x; card.classList.add("dragging");
        function move(ev) { var x = local(ev, area).x - sx; card.style.left = Math.max(120, Math.min(640, 120 + x)) + "px"; }
        function up() {
          document.removeEventListener("mousemove", move); document.removeEventListener("mouseup", up);
          document.removeEventListener("touchmove", move); document.removeEventListener("touchend", up);
          card.classList.remove("dragging");
          guard(function () {
            var dist = card.offsetLeft - 120, sec = (Date.now() - t0) / 1000;
            card.style.left = "120px";
            if (dist < 420) { lamp.className = "task_reader_lamp bad"; say("最後まで、スワイプしよう", true); se("se_wrong.mp3"); addMiss(); return; }
            if (sec < 0.35) { lamp.className = "task_reader_lamp bad"; say("速すぎる……もう一度。（自動ドアが、ピクリとも動かない）", true); se("se_wrong.mp3"); addMiss(); return; }
            if (sec > 1.6) { lamp.className = "task_reader_lamp bad"; say("遅すぎる……もう一度", true); se("se_wrong.mp3"); addMiss(); return; }
            lamp.className = "task_reader_lamp ok"; finish();
          })();
        }
        document.addEventListener("mousemove", move); document.addEventListener("mouseup", up);
        document.addEventListener("touchmove", move, { passive: false }); document.addEventListener("touchend", up);
      }
      card.addEventListener("mousedown", guard(down));
      card.addEventListener("touchstart", guard(down), { passive: false });
    }
  };

  // ---- 認証コードを入れる ----
  TASKS.code = {
    title: "認証コードを入れる（二要素認証）",
    help: "スマホに届いた6桁の番号を、テンキーで入れよう",
    build: function (area) {
      var code = ""; for (var i = 0; i < 6; i++) code += Math.floor(Math.random() * 10);
      T.answer = code;
      var phone = el("div", "task_phone", area, "<small>認証コード</small><b>" + code + "</b><small>このコードは、だれにも教えないでください</small>");
      var screen = el("div", "task_code_screen", area);
      var pad = el("div", "task_keypad", area), input = "";
      function show() { screen.innerHTML = (input + "______").slice(0, 6).split("").join(" "); }
      show();
      ["1", "2", "3", "4", "5", "6", "7", "8", "9", "消す", "0", "決定"].forEach(function (k) {
        var b = el("button", "task_key", pad, k);
        b.onclick = guard(function () {
          if (k === "消す") input = "";
          else if (k === "決定") {
            if (input === code) { finish(); return; }
            shake(screen); say("番号が、ちがう。スマホを、よく見よう", true); input = "";
          } else if (input.length < 6) { input += k; se("se_typewriter_key.mp3"); }
          show();
        });
      });
    }
  };

  // ---- 宛先を振り分ける ----
  TASKS.mail = {
    title: "案内メールの宛先を振り分ける",
    help: "宛先をドラッグして、TO・CC・BCC の欄に入れよう。全部入れたら「送信」",
    build: function (area) {
      var rule = el("div", "task_rule", area, "TO：営業部のみんな　／　CC：先輩　／　BCC：取引先（取引先どうしに、アドレスを見せない）");
      var boxes = {};
      ["TO", "CC", "BCC"].forEach(function (k, i) {
        var b = el("div", "task_mailbox", area, "<span>" + k + "</span>"); b.style.top = (70 + i * 92) + "px"; b.dataset.key = k; boxes[k] = b;
      });
      // 札には「名前」と「立場」を大きく出して、アドレスは小さく添える
      var people = shuffle([
        { name: "営業部のみんな", short: "営業部", role: "社内", addr: "eigyo@ourcompany", key: "TO" },
        { name: "先輩", short: "先輩", role: "社内", addr: "senpai@ourcompany", key: "CC" },
        { name: "A商事　田中さま", short: "A商事", role: "取引先", addr: "a-shoji@client-a", key: "BCC" },
        { name: "B工業　佐藤さま", short: "B工業", role: "取引先", addr: "b-kogyo@client-b", key: "BCC" },
        { name: "C商店　鈴木さま", short: "C商店", role: "取引先", addr: "c-shoten@client-c", key: "BCC" }
      ]);
      var placed = 0, count = { TO: 0, CC: 0, BCC: 0 };
      people.forEach(function (p, i) {
        var chip = el("div", "task_chip " + (p.role === "取引先" ? "client" : "inhouse"), area,
          "<b>" + p.name + "</b><small>" + p.role + "　" + p.addr + "</small>");
        chip.style.left = "30px"; chip.style.top = (52 + i * 72) + "px";
        draggable(chip, [boxes.TO, boxes.CC, boxes.BCC], function (box) {
          if (!box) return false;
          if (box.dataset.key !== p.key) {
            shake(box);
            say(p.key === "BCC" ? "取引先どうしにアドレスが見えちゃう。取引先は BCC だ" : "その人は、そこじゃないみたいだ", true);
            return false;
          }
          // 欄に入れた札は、短い名前だけの小さな札にして、横に並べる（重ならないように）
          var k = box.dataset.key; count[k]++;
          chip.innerHTML = "<b>" + p.short + "</b>";
          chip.classList.add("fixed");
          chip.style.left = (box.offsetLeft + 78 + (count[k] - 1) * 136) + "px"; chip.style.top = (box.offsetTop + 22) + "px";
          se("se_piko.mp3");
          if (++placed === people.length) send.disabled = false;
          return true;
        });
      });
      var send = el("button", "task_btn task_send", area, "送信"); send.disabled = true;
      send.onclick = guard(function () { finish(); });
    }
  };

  // ---- ファイルを片付ける（files）／クラウドに置く（cloud） ----
  function sortTask(title, help, bins, items) {
    return {
      title: title, help: help,
      build: function (area) {
        var targets = bins.map(function (b, i) {
          var t = el("div", "task_bin " + (b.cls || ""), area, "<span>" + b.label + "</span>");
          t.style.right = "50px"; t.style.top = (40 + i * (330 / bins.length + 20)) + "px"; t.style.height = (330 / bins.length) + "px";
          t.dataset.key = b.key; return t;
        });
        var left = 0;
        shuffle(items.slice()).forEach(function (it, i) {
          var f = el("div", "task_file", area, it.name); f.style.left = (30 + (i % 2) * 250) + "px"; f.style.top = (40 + Math.floor(i / 2) * 84) + "px";
          left++;
          draggable(f, targets, function (bin) {
            if (!bin) return false;
            if (bin.dataset.key !== it.key) { shake(bin); say(it.hint, true); return false; }
            f.classList.add("gone"); se(bin.dataset.key === "trash" || bin.dataset.key === "shred" ? "se_hatch_open_close.mp3" : "se_piko.mp3");
            setTimeout(function () { if (f.parentNode) f.parentNode.removeChild(f); }, 200);
            if (--left === 0) finish();
            return true;
          });
        });
      }
    };
  }
  TASKS.files = sortTask("フォルダを片付ける",
    "新しいプロジェクトのファイルは「new_project」へ、古いものは「ゴミ箱」へドラッグ",
    [{ key: "new", label: "new_project フォルダ" }, { key: "trash", label: "ゴミ箱", cls: "trash" }],
    [{ name: "設計書_v2.docx", key: "new", hint: "これは新しい設計書。消しちゃだめだ" },
     { name: "テスト計画.xlsx", key: "new", hint: "これから使うファイルだ" },
     { name: "old_設計書_v1.docx", key: "trash", hint: "「old」は古いファイル。片付けよう" },
     { name: "old_メモ.txt", key: "trash", hint: "「old」は古いファイル。片付けよう" },
     { name: "スケジュール.xlsx", key: "new", hint: "これから使うファイルだ" },
     { name: "old_backup.zip", key: "trash", hint: "「old」は古いファイル。片付けよう" }]);
  TASKS.cloud = sortTask("研修資料を、クラウドの正しいフォルダへ",
    "ファイルの名前を見て、クラウドの「人事部」か「営業部」のフォルダへドラッグ",
    [{ key: "hr", label: "クラウド：人事部 / 研修" }, { key: "sales", label: "クラウド：営業部 / 提案" }],
    [{ name: "新人研修_1日目.pdf", key: "hr", hint: "研修の資料は、人事部のフォルダだ" },
     { name: "新人研修_2日目.pdf", key: "hr", hint: "研修の資料は、人事部のフォルダだ" },
     { name: "研修アンケート.xlsx", key: "hr", hint: "研修の資料は、人事部のフォルダだ" },
     { name: "提案書_A社.pptx", key: "sales", hint: "提案書は、営業部のフォルダだ" },
     { name: "見積書_B社.xlsx", key: "sales", hint: "見積書は、営業部のフォルダだ" }]);
  TASKS.shredder = sortTask("書類を片付ける",
    "名前や住所が入った書類は「シュレッダー」へ。それ以外は「棚」へドラッグ",
    [{ key: "shred", label: "シュレッダー", cls: "shred" }, { key: "shelf", label: "書類棚" }],
    [{ name: "顧客名簿（住所・電話）", key: "shred", hint: "名前や住所が入っている。個人情報だ" },
     { name: "申込書の控え（氏名入り）", key: "shred", hint: "名前が入っている。個人情報だ" },
     { name: "会議の議事録", key: "shelf", hint: "これは、個人情報じゃない。棚にしまおう" },
     { name: "サーバの設定手順書", key: "shelf", hint: "これは、個人情報じゃない。棚にしまおう" },
     { name: "名刺のコピー", key: "shred", hint: "名刺には、名前や電話番号が入っている" },
     { name: "社内イベントのお知らせ", key: "shelf", hint: "これは、個人情報じゃない。棚にしまおう" }]);

  // ---- アップデートを見守る ----
  TASKS.update = {
    title: "パソコン30台のアップデート",
    help: "「開始」を押して見守ろう。赤くなったパソコンは、クリックしてやり直す",
    build: function (area) {
      var grid = el("div", "task_pcgrid", area), pcs = [];
      for (var i = 0; i < 30; i++) {
        var p = el("div", "task_pc", grid, "<i></i><span>PC" + (i + 1) + "</span>");
        pcs.push({ node: p, v: 0, fail: false, done: false });
      }
      var failSet = shuffle(pcs.slice()).slice(0, 3);
      failSet.forEach(function (p) { p.willFail = true; });
      var start = el("button", "task_btn task_start", area, "開始"), timer = 0;
      start.onclick = guard(function () {
        start.disabled = true; say("アップデート中……");
        timer = setInterval(guard(function () {
          if (!T) { clearInterval(timer); return; }
          var all = true;
          pcs.forEach(function (p) {
            if (p.done) return;
            all = false;
            if (p.fail) return;
            p.v += 1 + Math.random() * 3;
            if (p.willFail && p.v > 60) { p.fail = true; p.willFail = false; p.node.classList.add("fail"); say("失敗したパソコンがある！ クリックして、やり直そう", true); return; }
            if (p.v >= 100) { p.v = 100; p.done = true; p.node.classList.add("done"); }
            p.node.querySelector("i").style.height = p.v + "%";
          });
          if (all) { clearInterval(timer); finish(); }
        }), 80);
      });
      pcs.forEach(function (p) {
        p.node.onclick = guard(function () {
          if (!p.fail) return;
          p.fail = false; p.v = 0; p.node.classList.remove("fail"); se("se_piko.mp3"); say("やり直し中……");
        });
      });
    }
  };

  // ---- ログからエラーの行を探す ----
  TASKS.log = {
    title: "ログから、エラーの行を探す",
    help: "流れてくるログの中から、ERROR の行を3つクリックしよう",
    build: function (area) {
      var box = el("div", "task_logbox", area), list = el("div", "task_loglist", box);
      var normal = ["INFO  ログイン成功 user=tanaka", "INFO  バックアップ開始", "INFO  バックアップ完了", "INFO  ページ表示 /top 120ms",
        "WARN  ディスク使用率 72%", "INFO  メール送信 1件", "INFO  ログアウト user=suzuki", "INFO  定期チェック OK"];
      var errors = ["ERROR データベースに接続できない", "ERROR ファイルが見つからない report.csv", "ERROR メモリ不足で処理が止まった"];
      var lines = [];
      for (var i = 0; i < 30; i++) lines.push({ text: normal[Math.floor(Math.random() * normal.length)], err: false });
      shuffle([4, 13, 22]).forEach(function (pos, k) { lines.splice(pos, 0, { text: errors[k], err: true }); });
      var found = 0;
      lines.forEach(function (ln, i) {
        var row = el("div", "task_logline" + (ln.err ? " err" : ""), list, "09:" + (10 + i) + ":0" + (i % 10) + "  " + ln.text);
        row.onclick = guard(function () {
          if (row.classList.contains("found")) return;
          if (!ln.err) { shake(row); say("それは、ふつうのログだ。ERROR を探そう", true); return; }
          row.classList.add("found"); se("se_piko.mp3"); say("見つけた！ あと " + (3 - (++found)) + " つ");
          if (found === 3) finish();
        });
      });
      // ゆっくり上へ流れる（最後まで行ったら、上に戻る）
      var y = 0, timer = setInterval(function () {
        if (!T) { clearInterval(timer); return; }
        y += 0.6; if (y > list.offsetHeight - box.offsetHeight + 40) y = 0;
        list.style.transform = "translateY(" + (-y) + "px)";
      }, 30);
    }
  };

  // ---- コーヒーを入れる ----
  TASKS.coffee = {
    title: "コーヒーを入れる",
    help: "光ったボタンを、同じ順番で押そう（連打すると、お湯しか出ない）",
    build: function (area) {
      var names = ["豆", "水", "ミルク", "砂糖", "抽出"], btns = [];
      var machine = el("div", "task_machine", area, "<span>コーヒーマシン</span>");
      names.forEach(function (n, i) {
        var b = el("button", "task_cbtn", machine, n); btns.push(b);
        b.onclick = guard(function () { press(i); });
      });
      var seq = [], input = [], showing = false, round = 3;
      for (var i = 0; i < 5; i++) seq.push(Math.floor(Math.random() * 5));
      T.answer = seq; // テスト用
      function play(len) {
        showing = true; input = []; say("よく見て……");
        var k = 0;
        (function next() {
          if (!T) return;
          if (k >= len) { showing = false; say("同じ順番で、押そう（" + len + "回）"); return; }
          var b = btns[seq[k]]; b.classList.add("lit"); se("se_piko.mp3");
          setTimeout(function () { b.classList.remove("lit"); k++; setTimeout(next, 220); }, 420);
        })();
      }
      function press(i) {
        if (showing) return;
        btns[i].classList.add("lit"); setTimeout(function () { btns[i].classList.remove("lit"); }, 150);
        if (seq[input.length] !== i) { shake(machine); say("お湯しか出なかった……。もう一度", true); setTimeout(function () { play(round); }, 700); return; }
        input.push(i); se("se_typewriter_key.mp3");
        if (input.length === round) {
          if (round >= 5) { finish(); return; }
          round++; setTimeout(function () { play(round); }, 600);
        }
      }
      setTimeout(function () { play(round); }, 500);
    }
  };

  // ---------------------------------------------------------
  // 12/14 に足したタスク（その日に習うことと、つながるもの）
  // ---------------------------------------------------------

  // ---- パソコンの部品をはめる（1章2日目：ハードウェア）----
  TASKS.parts = {
    title: "新しいパソコンに、部品をはめる",
    help: "部品を、ちょうどいい場所へドラッグしよう。パソコンの外で使うものは、右下の箱へ",
    build: function (area) {
      var board = el("div", "task_board", area, "<span>マザーボード</span>");
      var slots = [
        { key: "cpu", label: "考える場所<br><small>（ソケット）</small>", x: 30, y: 50, w: 170, h: 150 },
        { key: "mem", label: "作業する机<br><small>（電源を切ると消える）</small>", x: 220, y: 30, w: 220, h: 90 },
        { key: "ssd", label: "しまっておく本棚<br><small>（電源を切っても残る）</small>", x: 220, y: 135, w: 220, h: 90 }
      ];
      var targets = slots.map(function (s) {
        var t = el("div", "task_slot", board, "<div>" + s.label + "</div>");
        t.style.left = s.x + "px"; t.style.top = s.y + "px"; t.style.width = s.w + "px"; t.style.height = s.h + "px"; t.dataset.key = s.key; return t;
      });
      var outside = el("div", "task_bin task_outside", area, "<span>パソコンの外で使う</span>");
      outside.style.right = "30px"; outside.style.top = "300px"; outside.style.height = "90px"; outside.style.width = "250px"; outside.dataset.key = "out";
      targets.push(outside);
      var parts = [
        { name: "CPU", key: "cpu", hint: "CPU は、計算して考える部品。「考える場所」だ" },
        { name: "メモリ", key: "mem", hint: "メモリは、作業中のものを置く机。電源を切ると消える" },
        { name: "SSD（ストレージ）", key: "ssd", hint: "SSD は、データをしまっておく本棚。電源を切っても残る" },
        { name: "マウス", key: "out", hint: "マウスは、パソコンの外につなぐ道具だ" }
      ];
      var left = parts.length;
      shuffle(parts.slice()).forEach(function (p, i) {
        var f = el("div", "task_file task_part", area, p.name); f.style.left = "30px"; f.style.top = (30 + i * 72) + "px";
        draggable(f, targets, function (t) {
          if (!t) return false;
          if (t.dataset.key !== p.key) { shake(t); say(p.hint, true); return false; }
          f.classList.add("gone"); t.classList.add("ok"); se("se_piko.mp3");
          setTimeout(function () { if (f.parentNode) f.parentNode.removeChild(f); }, 200);
          if (--left === 0) finish();
          return true;
        });
      });
    }
  };

  // ---- 黒い画面に、コマンドを打つ（1章3日目：はじめてのLinux）----
  TASKS.terminal = {
    title: "黒い画面に、コマンドを打つ",
    help: "やることを読んで、コマンドを打って Enter。使うのは pwd・ls・cd のどれか",
    build: function (area) {
      var steps = [
        { goal: "今いる場所を、確かめよう", ok: ["pwd"], out: "/home/shinjin", hint: "今いる場所を表示するのは「pwd」だ" },
        { goal: "ログの置き場所「/var/log」へ、移動しよう", ok: ["cd /var/log", "cd /var/log/"], out: "", hint: "移動するのは「cd」。cd のあとに、行き先を書く" },
        { goal: "フォルダの中に、何があるか見よう", ok: ["ls"], out: "app.log    backup.log    error.log", hint: "中身を一覧で見るのは「ls」だ" }
      ];
      var term = el("div", "task_term", area), lines = el("div", "task_term_lines", term);
      var goal = el("div", "task_term_goal", area);
      var row = el("div", "task_term_row", term, "<span class='task_term_prompt'>shinjin@server:~$ </span>");
      var input = el("input", "task_term_input", row); input.setAttribute("spellcheck", "false"); input.setAttribute("autocomplete", "off");
      var k = 0, cwd = "~";
      function showGoal() { goal.innerHTML = "やること（" + (k + 1) + "/" + steps.length + "）：<b>" + steps[k].goal + "</b>"; }
      function print(s, cls) { el("div", "task_term_line" + (cls ? " " + cls : ""), lines, s.replace(/</g, "&lt;")); }
      showGoal();
      // ゲーム本体のキー操作（Space でメッセージを消す、など）に伝わらないようにする
      ["keydown", "keyup", "keypress"].forEach(function (ev) { input.addEventListener(ev, function (e) { e.stopPropagation(); }); });
      input.addEventListener("keydown", guard(function (e) {
        if (e.key !== "Enter" || e.isComposing) return;
        var cmd = input.value.replace(/\s+/g, " ").trim(); input.value = "";
        if (!cmd) return;
        print("shinjin@server:" + cwd + "$ " + cmd);
        if (steps[k].ok.indexOf(cmd) === -1) {
          print(cmd.split(" ")[0] + ": ちがうみたいだ", "bad"); shake(term); say(steps[k].hint, true); return;
        }
        if (steps[k].out) print(steps[k].out, "good");
        if (k === 1) { cwd = "/var/log"; row.querySelector(".task_term_prompt").textContent = "shinjin@server:/var/log$ "; }
        se("se_typewriter_key.mp3");
        if (++k === steps.length) { say("できた！"); finish(); return; }
        say("いいね！ 次へ"); showGoal();
      }));
      term.addEventListener("click", function () { input.focus(); });
      setTimeout(function () { input.focus(); }, 300);
    }
  };

  // ---- あやしいメールの、おかしなところを見つける（2章3日目・4章4日目）----
  var PHISH = {
    1: { subject: "【至急】セキュリティ更新をしてください",
         parts: [
           { t: "差出人：情報システム部 &lt;it-support@<u>handsome-co.security-update.example</u>&gt;", bad: true, why: "会社のアドレスじゃない。名前だけ、それっぽくしている" },
           { t: "社員のみなさま　いつもおつかれさまです。", bad: false },
           { t: "<b>本日中に</b>更新しないと、パソコンが<b>使えなくなります</b>。", bad: true, why: "あせらせて、考える時間をうばうのは、フィッシングの手口だ" },
           { t: "更新は、5分ほどで終わります。", bad: false },
           { t: "▶ <u>https://handsome-co.example/update</u>（本当の行き先：http://hs-update-login.example/xx）", bad: true, why: "見た目のURLと、本当の行き先がちがう" },
           { t: "よろしくお願いいたします。", bad: false }
         ] },
    2: { subject: "至急・内密に",
         parts: [
           { t: "差出人：社長 &lt;<u>shacho.handsome@freemail.example</u>&gt;", bad: true, why: "社長なのに、会社のアドレスじゃない。だれでも作れるフリーメールだ" },
           { t: "おつかれさま。", bad: false },
           { t: "取引先への振込先が変わった。<b>だれにも相談せず</b>、今日中に手続きしてくれ。", bad: true, why: "「だれにも言うな」「今日中に」は、標的型攻撃でよくある言い方だ" },
           { t: "来週の会議は、予定どおりだ。", bad: false },
           { t: "添付：<u>振込先変更.pdf.exe</u>", bad: true, why: "PDF に見せかけた、実行ファイル（.exe）だ。開いちゃだめ" },
           { t: "以上、よろしく。", bad: false }
         ] }
  };
  TASKS.phish = {
    title: "あやしいメールの、おかしなところを見つける",
    help: "メールの中で、おかしいところを3つクリックしよう",
    build: function (area) {
      var m = PHISH[(T.opt.variant | 0) || 1] || PHISH[1];
      var mail = el("div", "task_mail", area);
      el("div", "task_mail_subject", mail, "件名：" + m.subject);
      var found = 0;
      m.parts.forEach(function (p) {
        var row = el("div", "task_mail_part", mail, p.t);
        row.onclick = guard(function () {
          if (row.classList.contains("found")) return;
          if (!p.bad) { shake(row); say("そこは、ふつうの文だ", true); return; }
          row.classList.add("found"); se("se_piko.mp3"); found++;
          say(p.why + (found < 3 ? "（あと " + (3 - found) + " つ）" : ""));
          if (found === 3) setTimeout(finish, 900);
        });
      });
    }
  };

  // ---- 人ごとに「見られる範囲」を決める（3章3日目：最小権限）----
  TASKS.perm = sortTask("顧客データベースの、権限を決める",
    "その人の仕事に、必要な分だけ。人を「編集できる」「見るだけ」「さわれない」へドラッグ",
    [{ key: "edit", label: "編集できる" }, { key: "read", label: "見るだけ" }, { key: "none", label: "さわれない", cls: "trash" }],
    [{ name: "データベース担当（データを直す）", key: "edit", hint: "データを直すのが仕事。編集が必要だ" },
     { name: "営業（お客さまの連絡先を確かめる）", key: "read", hint: "確かめるだけなら、見るだけで足りる" },
     { name: "経理（請求先を確かめる）", key: "read", hint: "確かめるだけなら、見るだけで足りる" },
     { name: "退職した元社員", key: "none", hint: "もう会社の人じゃない。すぐに止める" },
     { name: "インターン（お客さまの情報は使わない）", key: "none", hint: "仕事で使わないなら、さわれなくていい" }]);

  // ---- ルールに合う、強いパスワードを作る（4章1日目：総当たり攻撃）----
  TASKS.password = {
    title: "強いパスワードを作る",
    help: "ルールを全部満たすパスワードを打って「決定」。（本物のパスワードは打たないでね）",
    build: function (area) {
      var BAN = ["password", "doukidoor", "1234", "qwerty", "handsome", "shinjin"];
      var rules = [
        { label: "12文字以上", f: function (s) { return s.length >= 12; } },
        { label: "英語の大文字が入っている", f: function (s) { return /[A-Z]/.test(s); } },
        { label: "英語の小文字が入っている", f: function (s) { return /[a-z]/.test(s); } },
        { label: "数字が入っている", f: function (s) { return /[0-9]/.test(s); } },
        { label: "記号が入っている（! ? # など）", f: function (s) { return /[^A-Za-z0-9]/.test(s); } },
        { label: "よくある言葉・名前が入っていない", f: function (s) { var l = s.toLowerCase(); return s.length > 0 && BAN.every(function (b) { return l.indexOf(b) === -1; }); } }
      ];
      var box = el("div", "task_pw", area);
      var input = el("input", "task_pw_input", box); input.setAttribute("spellcheck", "false"); input.setAttribute("autocomplete", "off");
      var meter = el("div", "task_pw_meter", box), bar = el("i", "", meter);
      var list = el("div", "task_pw_rules", area);
      var items = rules.map(function (r) { return el("div", "task_pw_rule", list, "□ " + r.label); });
      var btn = el("button", "task_btn task_pw_ok", area, "決定");
      function check() {
        var s = input.value, n = 0;
        rules.forEach(function (r, i) { var ok = r.f(s); items[i].className = "task_pw_rule" + (ok ? " ok" : ""); items[i].innerHTML = (ok ? "☑ " : "□ ") + r.label; if (ok) n++; });
        bar.style.width = (n / rules.length * 100) + "%"; bar.className = n === rules.length ? "full" : "";
        return n === rules.length;
      }
      ["keydown", "keyup", "keypress"].forEach(function (ev) { input.addEventListener(ev, function (e) { e.stopPropagation(); }); });
      input.addEventListener("input", guard(function () { check(); if (T.msg.className.indexOf("bad") !== -1) say(T.def.help); }));
      input.addEventListener("keydown", guard(function (e) { if (e.key === "Enter" && !e.isComposing) btn.onclick(); }));
      btn.onclick = guard(function () {
        if (check()) { say("総当たりでも、なかなか破られないパスワードだ！"); finish(); return; }
        var miss = rules.filter(function (r) { return !r.f(input.value); })[0];
        shake(box); say("まだ足りない：「" + miss.label + "」", true);
      });
      check(); setTimeout(function () { input.focus(); }, 300);
    }
  };

  // ---- 監視のグラフ：急に増えた瞬間を押す（6章1日目：小さな異変）----
  TASKS.graph = {
    title: "ディスクのグラフを、見張る",
    help: "赤い線（80%）を超えたら、すぐに「異常あり！」を押そう。3回つかまえたら、終わり",
    build: function (area) {
      var chart = el("div", "task_chart", area), line = el("div", "task_chart_line", chart, "<span>80%</span>");
      var N = 60, bars = [], vals = [];
      for (var i = 0; i < N; i++) { var b = el("i", "", chart); b.style.left = (i * 14) + "px"; bars.push(b); vals.push(45); }
      var btn = el("button", "task_btn task_alarm", area, "異常あり！");
      var caught = 0, spike = 0, cool = 30, tick = 0, gotThis = false;
      function draw() {
        vals.forEach(function (v, i) { bars[i].style.height = (v * 3) + "px"; bars[i].className = v > 80 ? "over" : ""; });
      }
      var timer = setInterval(guard(function () {
        if (!T) { clearInterval(timer); return; }
        tick++;
        var v;
        if (spike > 0) { v = 84 + Math.random() * 10; spike--; if (spike === 0) { gotThis = false; cool = 25 + Math.floor(Math.random() * 20); } }
        else { v = 38 + Math.random() * 18; if (--cool <= 0) { spike = 14; gotThis = false; } }
        vals.shift(); vals.push(v); draw();
      }), 120);
      draw();
      btn.onclick = guard(function () {
        if (vals[N - 1] > 80 && !gotThis) {
          gotThis = true; caught++; se("se_piko.mp3"); say("つかまえた！（" + caught + "/3）");
          if (caught === 3) { clearInterval(timer); finish(); }
        } else if (vals[N - 1] > 80) {
          say("それは、もう報告した。次を待とう");
        } else { shake(btn); say("まだ、ふつうの値だ。あわてないで", true); }
      });
    }
  };

  // ---------------------------------------------------------
  // 開く・終わる・閉じる
  // ---------------------------------------------------------
  function open(opt) {
    if (T) return;
    var def = TASKS[opt.type];
    if (!def) throw new Error("知らないタスク: " + opt.type);
    var root = el("div", "task_root");
    (document.querySelector(".tyrano_base") || document.body).appendChild(root);
    var panel = el("div", "task_panel", root);
    var head = el("div", "task_head", panel);
    el("div", "task_title", head, "TASK　" + def.title);
    var time = el("div", "task_time", head, "0.0 秒");
    var area = el("div", "task_area", panel);
    var msg = el("div", "task_msg", panel, def.help);
    var skip = el("button", "task_btn task_skip", panel, "スキップ");
    T = { opt: opt, def: def, root: root, area: area, msg: msg, time: time, t0: Date.now(), done: false, timer: 0, miss: 0 };
    // ゲーム本体のクリック（文字送り）に伝わらないようにする
    root.addEventListener("click", function (e) { e.stopPropagation(); });
    root.addEventListener("mousedown", function (e) { e.stopPropagation(); });
    skip.onclick = guard(function () { close({ skipped: true }); });
    T.timer = setInterval(function () { if (T && !T.done) time.innerHTML = ((Date.now() - T.t0) / 1000).toFixed(1) + " 秒"; }, 100);
    se("se_piko.mp3");
    def.build(area);
  }

  // タスクを片付けた
  function finish() {
    if (!T || T.done) return;
    T.done = true;
    var sec = (Date.now() - T.t0) / 1000;
    T.time.innerHTML = sec.toFixed(1) + " 秒";
    se("se_correct.mp3");
    el("div", "task_clear", T.root.querySelector(".task_panel"), "<span>TASK CLEAR！</span>");
    setTimeout(function () { close({ skipped: false, time: sec }); }, 1100);
  }

  function close(res) {
    if (!T) return;
    var opt = T.opt, miss = T.miss;
    clearInterval(T.timer);
    if (T.root.parentNode) T.root.parentNode.removeChild(T.root);
    T = null;
    var r = { type: opt.type, time: res.time || 0, skipped: !!res.skipped, error: !!res.error, miss: miss };
    if (opt.onDone) opt.onDone(r);
  }

  // エラーが起きても、タスクを閉じてシナリオに戻す（詰まらないように）
  function guard(fn) {
    return function () {
      try { return fn.apply(this, arguments); }
      catch (e) {
        if (window.console) console.error("[task] エラーが起きたので、タスクを閉じます", e);
        close({ skipped: true, error: true });
      }
    };
  }

  window.TaskGame = {
    open: function (opt) {
      try { open(opt); }
      catch (e) {
        if (window.console) console.error("[task] タスクを開けませんでした", e);
        if (T) close({ skipped: true, error: true });
        else if (opt && opt.onDone) setTimeout(function () { opt.onDone({ type: opt.type, time: 0, skipped: true, error: true }); }, 0);
      }
    },
    isOpen: function () { return !!T; },
    types: function () { return Object.keys(TASKS); },
    state: function () { return T; } // テスト・デバッグ用
  };
})();
