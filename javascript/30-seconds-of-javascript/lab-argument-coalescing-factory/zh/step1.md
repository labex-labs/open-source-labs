# 查找首个通过 JavaScript 测试的参数

在这一步中，你将创建一个函数，跳过缺失值、空字符串和 `NaN`。它是否也应该跳过 `0` 或 `false`？在本练习中，两者都是有效值。

## 根据谓词创建函数

使用终端创建练习文件 `example.js`。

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

外层函数接收谓词，并返回另一个函数。返回的函数通过闭包保留对 `validator` 的访问。它的剩余参数会把传入的参数收集到数组中。`find` 方法会返回第一个使谓词结果为真值的元素。如果没有匹配项，则返回 `undefined`。

## 选择要跳过的值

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

依次查看各行是否为 `Waldo`、`0`、`false` 和 `undefined`。`includes` 可以识别 `NaN`。该谓词只排除列表中指定的值。若直接判断参数本身的真值，会错误地排除第二和第三个结果。
