# 将整数小时转换为 am 或 pm

在这一步中，你将用 `am` 和 `pm` 格式化整点小时。午夜应显示为 `12am`，中午应显示为 `12pm`。想一想，`24` 是否也应显示为其中一个结果？

## 规范化小时

在终端中创建练习文件 `example.js`。该函数要求输入一个安全整数，表示从午夜起经过的小时数。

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

JavaScript 的取余运算对负数可能返回负值。加上 `24` 后再次取余，可将小时规范到 `0` 至 `23`。表达式 `hour % 12` 在午夜和中午都会得到零；后备值 `|| 12` 会在这两个边界显示 `12`。

## 检查日期边界

```bash
node - <<'JS'
const formatHour = require('./example.js');
for (const n of [-1, 0, 11, 12, 13, 24, 25]) {
  console.log(n, formatHour(n));
}
JS
```

逐一对照每个输入及其结果：

```text
-1 11pm
0 12am
11 11am
12 12pm
13 1pm
24 12am
25 1am
```

午夜前一小时显示为前一天的 `11pm`。输入 `25` 表示次日午夜后一小时，因此后缀是 `am`。此函数只格式化小时，不保留日期或时区。
