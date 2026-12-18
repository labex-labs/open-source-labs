# Análisis de números

En este paso analizarás números con el paquete estándar de Go `strconv`. Abre `~/project/number-parsing.go`. El archivo inicial contiene un `TODO` dentro de `main`. Sustituye el archivo por el ejemplo completo siguiente.

- Usa `ParseFloat` para un valor de punto flotante. La entrada lleva punto decimal aunque tu idioma normalmente use coma.
- Usa `ParseInt` para enteros con signo. Una base `0` permite que el prefijo determine la base; por ejemplo, `0x1c8` es hexadecimal.
- Usa `ParseUint` para un entero sin signo y `Atoi` para un `int` decimal.
- Comprueba el error antes de usar el resultado. La última llamada pasa deliberadamente `"wat"` a `Atoi`.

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

Cada conversión devuelve dos valores. Al pasarlos directamente a `show`, el valor y el error se reciben en ese orden. Guarda el archivo y ejecuta el programa en la terminal.

```bash
cd ~/project
/usr/local/go/bin/go run number-parsing.go
```

Compara la salida con estas seis líneas.

```text
1.234
123
456
789
135
strconv.Atoi: parsing "wat": invalid syntax
```

La tercera línea es el valor decimal de `0x1c8`. La última línea es esperada. Si la primera línea produce un error, comprueba que hayas escrito `1.234` con punto y conservado las comillas.
