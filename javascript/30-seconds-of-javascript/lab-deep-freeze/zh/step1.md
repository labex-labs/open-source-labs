# 深度冻结嵌套 JavaScript 对象和数组

在这一步中，你将检查冻结一个数组是否也会保护其中的数组。一次 `Object.freeze()` 调用只会冻结传入的对象；嵌套数组是另一个独立对象。

## 遍历每个嵌套对象

使用终端创建练习文件 `example.js`。这里处理普通数据对象和数组，其嵌套值存放在可枚举的字符串键下。

```bash
cd /home/labex/project
export PATH="$PATH:/usr/sbin/nodejs/bin:/usr/sbin/nodejs"
cat > example.js <<'JS'
function deepFreeze(value, seen = new WeakSet()) {
  if (value === null || typeof value !== "object" || seen.has(value)) {
    return value;
  }
  seen.add(value);
  for (const key of Object.keys(value)) {
    deepFreeze(value[key], seen);
  }
  return Object.freeze(value);
}

module.exports = deepFreeze;
JS
```

第一项检查会跳过 `null` 和原始值。函数在遍历子项之前先用 `WeakSet` 记录每个对象，因此遇到循环引用时，不会无限次回到同一个对象。循环会遍历 `Object.keys()` 返回的自有可枚举字符串键。存放在 Symbol 键或不可枚举键下的嵌套值不在本例范围内。

## 在严格模式下测试两层

运行以下命令。JavaScript 程序的第一行启用严格模式。每次赋值都有单独的错误处理，因此第一次失败后仍会运行第二项测试。

```bash
node - <<'JS'
"use strict";
const deepFreeze = require("./example.js");
const val = deepFreeze([1, [2, 3]]);
try { val[0] = 3; } catch (error) { console.log(error.name); }
try { val[1][0] = 4; } catch (error) { console.log(error.name); }
console.log(JSON.stringify(val));
JS
```

预期两次赋值都被拒绝，随后输出未改变的数组。

```text
TypeError
TypeError
[1,[2,3]]
```

第一个 `TypeError` 对应外层数组；第二个表明嵌套数组也被冻结了。在严格模式之外，这些写入可能会静默失败。
