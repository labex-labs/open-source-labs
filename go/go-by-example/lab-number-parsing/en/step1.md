# Number Parsing

In this step, you will parse numbers with the Go standard library package `strconv`. Open `~/project/number-parsing.go`. The starter file contains a `TODO` inside `main`. Replace the file with the complete example below.

- Use `ParseFloat` for a floating-point value. The input uses a decimal point, even when your language normally uses a comma.
- Use `ParseInt` for signed integers. A base of `0` lets the prefix determine the base. For example, `0x1c8` is hexadecimal.
- Use `ParseUint` for an unsigned integer and `Atoi` for a decimal `int`.
- Check the error before using a result. The last call deliberately passes `"wat"` to `Atoi`.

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

Each conversion returns two values. Passing them directly to `show` supplies the value and the error in that order. Save the file and run the program in the terminal.

```bash
cd ~/project
/usr/local/go/bin/go run number-parsing.go
```

Compare your output with these six lines.

```text
1.234
123
456
789
135
strconv.Atoi: parsing "wat": invalid syntax
```

The third line is the decimal value of `0x1c8`. The final line is expected. If the first line reports an error, check that you entered `1.234` with a period and kept the quotation marks.
