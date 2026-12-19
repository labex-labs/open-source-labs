# JavaScript の判定を通過する最初の引数を見つける

このステップでは、値が未指定の場合、空文字列、`NaN` をスキップする関数を作成します。`0` や `false` もスキップするべきでしょうか？この演習では、どちらも有効な値として扱います。

## 述語から関数を作る

ターミナルで演習用ファイル `example.js` を作成します。

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const coalesceFactory =
  (validator) =>
  (...args) =>
    args.find(validator);

module.exports = coalesceFactory;
JS
```

外側の関数は述語を受け取り、別の関数を返します。返された関数はクロージャを通じて `validator` にアクセスできます。残余パラメーターは引数を配列にまとめます。`find` メソッドは、述語が真と評価される最初の要素を返します。一致するものがなければ `undefined` を返します。

## スキップする値を選ぶ

```bash
node - <<'JS'
const coalesceFactory = require('./example.js');
const customCoalesce = coalesceFactory(
  (v) => ![null, undefined, "", NaN].includes(v)
);
console.log(customCoalesce(undefined, null, NaN, "", "Waldo"));
console.log(customCoalesce(null, 0, 7));
console.log(customCoalesce("", false, true));
console.log(customCoalesce(null, NaN));
JS
```

別々の行に `Waldo`、`0`、`false`、`undefined` が表示されます。`includes` メソッドは `NaN` を認識できます。述語は指定した一覧にある値だけを拒否します。引数自体の truthy 判定を使うと、2つ目と3つ目の結果である `0` と `false` も誤って除外してしまいます。
