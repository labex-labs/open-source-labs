# JavaScript で関数を呼び出すか値を返すかを判定する

このステップでは、関数または通常の値を受け取るヘルパーを作成します。`1` を返す関数と、数値 `1` 自体の違いを考えてみましょう。

## どちらの入力にも対応する

ターミナルで演習用ファイル `example.js` を作成します。

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const callOrReturn = (fn, ...args) =>
  typeof fn === "function" ? fn(...args) : fn;

module.exports = callOrReturn;
JS
```

残余パラメーター `...args` は、最初の引数より後のすべての引数を集めます。`fn` が通常の呼び出し可能な関数なら、スプレッド構文で引数を順番どおりに渡します。ヘルパーは関数の呼び出し結果を返します。それ以外の場合は、追加の引数を無視して元の値を返します。ここでは通常の関数を使ってください。クラスコンストラクターも `"function"` 型ですが、`new` を使わずにこの方法で呼び出すことはできません。

## 結果を比べる

```bash
node - <<'JS'
const callOrReturn = require('./example.js');
console.log(callOrReturn((x) => x + 1, 1));
console.log(callOrReturn(1, 1));
console.log(callOrReturn((a, b) => a - b, 7, 3));
console.log(callOrReturn(false, 1));
JS
```

`2`、`1`、`4`、`false` の順に表示されることを確認します。1つ目の呼び出しでは入力値を1増やします。2つ目は数値をそのまま返します。3つ目は2つの引数の順序を確認します。最後は `false` の値も保持されることを示します。
