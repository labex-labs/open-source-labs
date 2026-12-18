# Zahlen parsen

In diesem Schritt parsen Sie Zahlen mit dem Go-Standardbibliothekspaket `strconv`. Öffnen Sie `~/project/number-parsing.go`. Die Startdatei enthält innerhalb von `main` einen `TODO`-Platzhalter. Ersetzen Sie die Datei durch das vollständige Beispiel:

- Verwenden Sie `ParseFloat` für einen Gleitkommawert. Die Eingabe verwendet einen Dezimalpunkt, auch wenn in Ihrer Sprache normalerweise ein Komma üblich ist.
- Verwenden Sie `ParseInt` für vorzeichenbehaftete Ganzzahlen. Mit der Basis `0` wird die Basis anhand des Präfixes bestimmt. Beispielsweise ist `0x1c8` eine Hexadezimalzahl.
- Verwenden Sie `ParseUint` für eine vorzeichenlose Ganzzahl und `Atoi` für einen dezimalen `int`.
- Prüfen Sie den Fehler, bevor Sie einen Ergebniswert verwenden. Der letzte Aufruf übergibt absichtlich `"wat"` an `Atoi`.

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

Jede Konvertierung gibt zwei Werte zurück. Wenn Sie diese direkt an `show` übergeben, erhält die Funktion zuerst den Wert und danach den Fehler. Speichern Sie die Datei und führen Sie das Programm im Terminal aus:

```bash
cd ~/project
/usr/local/go/bin/go run number-parsing.go
```

Vergleichen Sie die Ausgabe mit diesen sechs Zeilen:

```text
1.234
123
456
789
135
strconv.Atoi: parsing "wat": invalid syntax
```

Die dritte Zeile ist der Dezimalwert von `0x1c8`. Die letzte Zeile ist der erwartete Fehler von `strconv.Atoi`. Wenn die erste Zeile einen Fehler meldet, prüfen Sie, ob Sie `1.234` mit einem Punkt eingegeben und die Anführungszeichen beibehalten haben.
