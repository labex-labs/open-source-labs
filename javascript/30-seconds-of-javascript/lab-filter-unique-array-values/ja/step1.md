# JavaScript 配列で重複する値を1回ずつ列挙する

このステップでは、各値の最初と最後の位置を比較し、出現回数が1より多い値をそれぞれ1つだけ返します。`[1, 2, 2, 3, 4, 4, 5]` の場合、どの値が残るでしょうか？

## 重複する値を見つける

ターミナルでプロジェクトディレクトリに `example.js` を作成します。このファイルを演習で使います。

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const filterUnique = (arr) => {
  return [...new Set(arr)].filter(
    value => arr.indexOf(value) !== arr.lastIndexOf(value)
  );
};

module.exports = filterUnique;
JS
```

`Set` は各値を初めて現れた順序で1つずつ保持します。スプレッド演算子で配列に変換します。それぞれの値について、元の配列での `indexOf` と `lastIndexOf` を比較します。位置が異なれば、その値は2回以上現れています。この方法は文字列と有限数値で使えます。検索結果がどちらも `-1` になるため、重複する `NaN` は検出できません。

## 結果を確認する

```bash
node - <<'JS'
const filterUnique = require('./example.js');
console.log(filterUnique([1, 2, 2, 3, 4, 4, 5]));
console.log(filterUnique([4, 2, 2, 4, 4]));
console.log(filterUnique([1, 2, 3]));
JS
```

次の配列がこの順で表示されます。

```text
[ 2, 4 ]
[ 4, 2 ]
[]
```

2つ目の入力には `4` が3つあります。出力には1つだけ残り、入力で `2` より先に現れたため `2` の前に並びます。最後の配列には重複する値がありません。検証で使うため、ファイルは残しておきます。
