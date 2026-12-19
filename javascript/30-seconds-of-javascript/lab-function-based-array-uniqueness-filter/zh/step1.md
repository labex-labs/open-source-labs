# 保留所有存在匹配项的数组元素

在这一步中，你将保留 `id` 出现多次的对象。两个对象可以有相同的 ID，同时其他值仍然不同。练习需要保留这两条记录。

## 比较不同位置的元素

在终端中，将辅助函数保存到练习文件 `example.js`。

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

对于每个元素，`some` 会查找至少一个匹配项。条件 `i !== j` 可避免元素与自身匹配。回调函数会依次收到两个值及其索引。外层的 `filter` 会保留每个存在匹配项的元素。

## 按 ID 匹配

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

检查 ID 为 `0` 的两条记录，它们都会按原顺序保留。较短的输入不包含最后一个对象，因此其余每个 ID 都只出现一次。

```text
[ { id: 0, value: 'a' }, { id: 0, value: 'e' } ]
[]
```

该函数会保留每一条匹配记录，不会把匹配项归并成一个对象。对于较大的输入，重复搜索可能需要进行平方数量级的比较。
