;=========================================
; 仕事のタスク（手を動かす小さなミニゲーム）（[call] で呼ぶ）
; 画面の真ん中にタスクが出る。終わる（かスキップする）と、呼んだ場所に戻る。
; 早く終わったら、一緒にいた人の信頼度が少し上がる。
;   タスクの中身は data/others/task/task.js、見た目は task.css
;
; 使う変数
;   f.task_type … タスクの種類（wires / card / code / mail / files / cloud / update / log / shredder / coffee
;                 parts / terminal / phish / perm / password / graph）
;   f.task_variant … 同じ種類で中身を変える番号（phish の 1：フィッシング、2：標的型攻撃）。使ったら 0 に戻る
;   f.task_who  … 一緒にいる人（senpai / leader / eigyo / douki）。早く終わると、この人の信頼度 +1。空なら上がらない
;   f.task_last … 結果 { type, time: 秒, skipped, error, miss: まちがえた回数, clean: ミスなしで終えたか }
;   f.task_count / f.task_fast … これまでにやったタスクの数 / 早く終わった数
;   f.task_clean … これまでに「ミスなし」で終えた数
;   f.task_day_n / f.task_day_clean … 今日やった数 / 今日「ミスなし」で終えた数（日報に出す。日の始まりに 0 に戻す：transition.ks）
;   f.task_type_n / f.task_clean_type … 種類ごとの、やった数 / 「ミスなし」の数（例：f.task_clean_type.coffee）
;
; 「ミスなし」とは：スキップせずに、一度もまちがえずに終えたこと。スキップは「ミスあり」と同じ扱い
;   シナリオでは、タスクのすぐあとに f.task_last.clean を、f.tc（お仕事の結果のメモ）に入れておき、あとの場面でセリフを変える
;     例：[eval exp="f.tc = f.tc || {}; f.tc.gate = f.task_last.clean"]
;         [if exp="(f.tc || {}).gate === true"]（ミスなし）[elsif exp="(f.tc || {}).gate === false"]（ミスあり・スキップ）[else]（章セレクトなどで、そのタスクをやっていない）[endif]
;   エラーで止まったとき（プレイヤーのせいではない）は、「ミスなし」として扱い、数には入れない
;
; 呼び方
;   [eval exp="f.task_type = 'wires'; f.task_who = 'leader'"]
;   [call storage="system/task.ks"]
;=========================================
*start
[cm]
[layopt layer="message0" visible="false"]
;タスクのプログラムと見た目を読み込む（2回目からは読み込まない）
[if exp="!window.TaskGame"]
[loadcss file="./data/others/task/task.css"]
[loadjs storage="task/task.js"]
[endif]
[iscript]
TaskGame.open({
  type: f.task_type,
  variant: f.task_variant || 1,
  onDone: function (r) {
    f.task_last = r;
    TYRANO.kag.ftag.startTag("jump", { storage: "system/task.ks", target: "*done" });
  }
});
[endscript]
[s]

*done
[iscript]
//「早い」の目安（秒）。これより早く終わったら、信頼度が上がる
var good = { wires: 15, card: 8, code: 14, mail: 25, files: 22, cloud: 20, update: 18, log: 25, shredder: 22, coffee: 25,
             parts: 15, terminal: 35, phish: 25, perm: 25, password: 45, graph: 24 };
//中身を変える番号（f.task_variant）は、1回ごとに元に戻す
f.task_variant = 0;
var r = f.task_last, name = { senpai: "先輩", leader: "リーダー", eigyo: "営業", douki: "同期" }[f.task_who];
//ミスなしか（スキップは、ミスあり。エラーで止まったときは、ミスなしにして数えない）
r.miss = r.miss || 0;
r.clean = r.error ? true : (!r.skipped && r.miss === 0);
f.task_count = (f.task_count || 0) + 1;
if (!r.error) {
  f.task_day_n = (f.task_day_n || 0) + 1;
  if (r.clean) {
    f.task_day_clean = (f.task_day_clean || 0) + 1;
    f.task_clean = (f.task_clean || 0) + 1;
    f.task_clean_type = f.task_clean_type || {};
    f.task_clean_type[r.type] = (f.task_clean_type[r.type] || 0) + 1;
  }
  f.task_type_n = f.task_type_n || {};
  f.task_type_n[r.type] = (f.task_type_n[r.type] || 0) + 1;
}
f.toast = "";
if (r.skipped) {
  f.toast = "タスクを、スキップした";
} else if (r.time <= (good[r.type] || 20) && name) {
  f.task_fast = (f.task_fast || 0) + 1;
  f["t_" + f.task_who] += 1;
  f.toast = (r.clean ? "ミスなし！ " : "手際がいい！ ") + name + "の信頼度が上がった！（" + r.time.toFixed(1) + "秒）";
} else if (r.clean) {
  f.toast = "ミスなしで、完了！（" + r.time.toFixed(1) + "秒）";
} else {
  f.toast = "タスク完了！（" + r.time.toFixed(1) + "秒・ミス" + r.miss + "回）";
}
[endscript]
[call storage="system/toast.ks"]
[layopt layer="message0" visible="true"]
[return]
