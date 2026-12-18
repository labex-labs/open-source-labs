# Análise de números

Nesta etapa, você vai analisar números com o pacote padrão `strconv` do Go. Abra `~/project/number-parsing.go`. O arquivo inicial contém um `TODO` dentro de `main`. Substitua o arquivo pelo exemplo completo abaixo.

- Use `ParseFloat` para um valor de ponto flutuante. A entrada usa ponto decimal, mesmo que o seu idioma normalmente use vírgula.
- Use `ParseInt` para inteiros com sinal. A base `0` permite que o prefixo determine a base. Por exemplo, `0x1c8` é hexadecimal.
- Use `ParseUint` para um inteiro sem sinal e `Atoi` para um `int` decimal.
- Verifique o erro antes de usar o resultado. A última chamada passa deliberadamente `"wat"` para `Atoi`.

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

Cada conversão retorna dois valores. Ao passá-los diretamente para `show`, o valor e o erro são fornecidos nessa ordem. Salve o arquivo e execute o programa no terminal.

```bash
cd ~/project
/usr/local/go/bin/go run number-parsing.go
```

Compare sua saída com estas seis linhas.

```text
1.234
123
456
789
135
strconv.Atoi: parsing "wat": invalid syntax
```

A terceira linha é o valor decimal de `0x1c8`. A última linha é esperada. Se a primeira linha indicar um erro, confira se você digitou `1.234` com ponto decimal e manteve as aspas.
