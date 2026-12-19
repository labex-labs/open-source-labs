# 调用函数或原样返回值

在这一步中，你将构建一个辅助函数，让它既能接收函数，也能接收普通值。请思考：返回 `1` 的函数与数值 `1` 本身有什么区别？

## 处理这两种输入

在终端中创建练习文件 `example.js`。

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
const callOrReturn = (fn, ...args) =>
  typeof fn === "function" ? fn(...args) : fn;

module.exports = callOrReturn;
JS
```

剩余参数 `...args` 会收集第一个参数之后的所有参数。如果 `fn` 是普通的可调用函数，展开语法会按顺序将这些参数传给它。辅助函数随后返回调用结果。否则，它会原样返回输入值，并忽略其他参数。这里使用普通函数。类构造函数的类型也是 `"function"`，但不能在不使用 `new` 的情况下这样调用。

## 比较结果

```bash
node - <<'JS'
const callOrReturn = require('./example.js');
console.log(callOrReturn((x) => x + 1, 1));
console.log(callOrReturn(1, 1));
console.log(callOrReturn((a, b) => a - b, 7, 3));
console.log(callOrReturn(false, 1));
JS
```

依次查看结果 `2`、`1`、`4` 和 `false`。第一次调用会将输入加一；第二次直接返回数值；第三次用于检查两个参数的顺序；最后一次表明 `false` 值会原样保留。
