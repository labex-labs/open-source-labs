# 数値の解析

このステップでは、Go 標準ライブラリの `strconv` パッケージで数値を解析します。`~/project/number-parsing.go` を開いてください。開始用ファイルの `main` 内には `TODO` があります。ファイル全体を次の例に置き換えます。

- 浮動小数点数には `ParseFloat` を使います。通常は小数点にコンマを使う言語でも、入力にはピリオドを使います。
- 符号付き整数には `ParseInt` を使います。基数に `0` を指定すると、接頭辞に応じて基数が決まります。たとえば `0x1c8` は 16 進数です。
- 符号なし整数には `ParseUint`、10 進の `int` には `Atoi` を使います。
- 結果を使う前にエラーを確認します。最後の呼び出しでは、意図的に `Atoi` へ `"wat"` を渡します。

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

各変換は 2 つの値を返します。これらを直接 `show` に渡すと、値、エラーの順に引数へ渡されます。ファイルを保存して、ターミナルでプログラムを実行します。

```bash
cd ~/project
/usr/local/go/bin/go run number-parsing.go
```

次の 6 行と出力を比較してください。

```text
1.234
123
456
789
135
strconv.Atoi: parsing "wat": invalid syntax
```

3 行目は `0x1c8` を 10 進数で表した値です。最後の行は想定どおりのエラーです。最初の行でエラーが出た場合は、`1.234` の小数点にピリオドを使い、引用符を残しているか確認してください。
