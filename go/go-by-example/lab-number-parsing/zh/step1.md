# 数字解析

本步骤将使用 Go 标准库中的 `strconv` 包解析数字。打开 `~/project/number-parsing.go`。初始文件在 `main` 中包含一个 `TODO`。请将文件内容替换为下面的完整示例。

- 使用 `ParseFloat` 解析浮点数。输入使用英文句点作为小数点，即使你所用语言通常使用逗号。
- 使用 `ParseInt` 解析有符号整数。基数设为 `0` 时，会根据前缀推断进制。例如，`0x1c8` 是十六进制数。
- 使用 `ParseUint` 解析无符号整数，并使用 `Atoi` 解析十进制 `int`。
- 使用结果前先检查错误。最后一次调用故意将 `"wat"` 传给 `Atoi`。

```go
package main

import (
    "fmt"
    "strconv"
)

func show(value interface{}, err error) {
    if err != nil {
        fmt.Println(err)
        return
    }
    fmt.Println(value)
}

func main() {
    show(strconv.ParseFloat("1.234", 64))
    show(strconv.ParseInt("123", 0, 64))
    show(strconv.ParseInt("0x1c8", 0, 64))
    show(strconv.ParseUint("789", 0, 64))
    show(strconv.Atoi("135"))
    show(strconv.Atoi("wat"))
}
```

每次转换都会返回两个值。将它们直接传给 `show` 时，第一个参数是值，第二个参数是错误。保存文件后，在终端中运行程序。

```bash
cd ~/project
/usr/local/go/bin/go run number-parsing.go
```

将输出与下面六行进行比较。

```text
1.234
123
456
789
135
strconv.Atoi: parsing "wat": invalid syntax
```

第三行是 `0x1c8` 对应的十进制值。最后一行是预期的错误。如果第一行报告错误，请检查输入是否使用句点写成 `1.234`，并确认保留了引号。
