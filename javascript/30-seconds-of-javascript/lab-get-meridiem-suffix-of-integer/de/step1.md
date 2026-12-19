# Eine ganzzahlige Stunde in JavaScript in AM oder PM umwandeln

In diesem Schritt formatierst du ganze Stunden mit `am` und `pm`. Mitternacht soll als `12am` und Mittag als `12pm` erscheinen. Überlege, welches dieser Ergebnisse auch für `24` gelten soll.

## Stunde normalisieren

Erstelle die Übungsdatei `example.js` im Terminal. Die Funktion erwartet eine sichere Ganzzahl, die eine Anzahl von Stunden seit Mitternacht darstellt.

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

Der Restoperator von JavaScript kann bei negativen Eingaben ein negatives Ergebnis liefern. Durch Addition von `24` und eine erneute Restoperation wird die Stunde in den Bereich von `0` bis `23` gebracht. Der Ausdruck `hour % 12` ergibt um Mitternacht und am Mittag null. Der Rückfallwert `|| 12` zeigt an beiden Grenzen zwölf an.

## Tagesgrenze prüfen

```bash
node - <<'JS'
const formatHour = require('./example.js');
for (const n of [-1, 0, 11, 12, 13, 24, 25]) {
  console.log(n, formatHour(n));
}
JS
```

Vergleiche jede Eingabe mit ihrem Ergebnis.

```text
-1 11pm
0 12am
11 11am
12 12pm
13 1pm
24 12am
25 1am
```

Eine Stunde vor Mitternacht ist `11pm` des vorherigen Tages. Die Eingabe `25` liegt eine Stunde nach der nächsten Mitternacht, daher lautet das Suffix `am`. Diese Funktion formatiert nur die Stunde und speichert weder ein Datum noch eine Zeitzone.
