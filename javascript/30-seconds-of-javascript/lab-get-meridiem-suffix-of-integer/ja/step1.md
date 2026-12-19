# JavaScript で整数の時刻を AM または PM に変換する

このステップでは、整数の時刻を `am` または `pm` を使って整形します。真夜中は `12am`、正午は `12pm` と表示します。`24` にも同じ規則を適用すると、どちらになるか考えてみましょう。

## 時刻を正規化する

ターミナルで演習用ファイル `example.js` を作成します。この関数は、真夜中からの経過時間を表す安全な整数を受け取ります。

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const getMeridiemSuffixOfInteger = (num) => {
  const hour = ((num % 24) + 24) % 24;
  const suffix = hour < 12 ? "am" : "pm";
  return (hour % 12 || 12) + suffix;
};

module.exports = getMeridiemSuffixOfInteger;
JS
```

JavaScript の剰余演算子は、負の入力に対して負の結果を返すことがあります。`24` を加えてからもう一度剰余を取ると、時刻が `0` から `23` の範囲に収まります。式 `hour % 12` は真夜中と正午で `0` になります。フォールバックの `|| 12` によって、どちらの境界でも12と表示されます。

## 日付の境界を確認する

```bash
node - <<'JS'
const formatHour = require('./example.js');
for (const n of [-1, 0, 11, 12, 13, 24, 25]) {
  console.log(n, formatHour(n));
}
JS
```

各入力と結果を照らし合わせます。

```text
-1 11pm
0 12am
11 11am
12 12pm
13 1pm
24 12am
25 1am
```

真夜中の1時間前は、前日の `11pm` です。入力 `25` は次の真夜中から1時間後なので、接尾辞は `am` になります。この関数は時刻だけを整形し、日付やタイムゾーンは保持しません。
