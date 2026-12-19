# 筛选出重复值并各保留一次

在这一步中，你将比较每个值第一次和最后一次出现的位置，只返回出现次数大于 1 的不同值。对于 `[1, 2, 2, 3, 4, 4, 5]`，哪些值应该保留下来？

## 查找重复值

在终端中，于项目目录创建练习文件 `example.js`。此文件用于完成练习。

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

`Set` 会按值首次出现的顺序各保留一份。展开运算符会把它转换为数组。对每个值，比较它在原数组中的 `indexOf` 和 `lastIndexOf`。位置不同，说明该值至少出现了两次。此实现适用于字符串和有限数值；由于两次搜索都会返回 `-1`，它无法识别重复的 `NaN` 值。

## 检查结果

```bash
node - <<'JS'
const filterUnique = require('./example.js');
console.log(filterUnique([1, 2, 2, 3, 4, 4, 5]));
console.log(filterUnique([4, 2, 2, 4, 4]));
console.log(filterUnique([1, 2, 3]));
JS
```

按顺序查看这些数组结果：

```text
[ 2, 4 ]
[ 4, 2 ]
[]
```

第二个输入中有三个 `4`。它在输出中只出现一次，并排在 `2` 前面，因为它在输入中先出现。最后一个数组没有重复值。保留此文件供验证使用。
