# JavaScript で一致する相手を持つ配列項目をすべて残す

このステップでは、`id` が複数回現れるオブジェクトを残します。2つのオブジェクトが同じ ID を持っていても、他の値は異なる場合があります。その場合は両方のレコードが必要です。

## 異なる位置を比較する

ターミナルで、ヘルパー関数を演習用ファイル `example.js` に保存します。

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const filterUniqueBy = (arr, fn) =>
  arr.filter((v, i) =>
    arr.some((x, j) => i !== j && fn(v, x, i, j))
  );

module.exports = filterUniqueBy;
JS
```

各項目について、`some` は少なくとも1つ一致する相手があるか探します。条件 `i !== j` により、項目が自分自身と一致することを防ぎます。コールバックには2つの値とそれぞれのインデックスが渡されます。外側の `filter` は、一致する相手を持つ各項目を残します。

## ID で一致させる

```bash
node - <<'JS'
const filterUniqueBy = require('./example.js');
const rows = [
  { id: 0, value: 'a' },
  { id: 1, value: 'b' },
  { id: 2, value: 'c' },
  { id: 3, value: 'd' },
  { id: 0, value: 'e' }
];
const byId = (a, b) => a.id === b.id;
console.log(filterUniqueBy(rows, byId));
console.log(filterUniqueBy(rows.slice(0, 4), byId));
JS
```

ID が `0` の2つのレコードが、元の順序のまま両方残ることを確認します。短い方の入力では最後のオブジェクトが除かれるため、残った各 ID は1回ずつしか現れません。

```text
[ { id: 0, value: 'a' }, { id: 0, value: 'e' } ]
[]
```

この関数は、一致するレコードをすべて残します。一致するグループを1つのオブジェクトにまとめるわけではありません。入力が大きい場合、繰り返し検索によって比較回数が二次的に増えることがあります。
