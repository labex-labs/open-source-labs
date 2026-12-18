# Box-Sizing-Reset

`index.html` und `style.css` sind bereits in der VM vorhanden.

Damit `border` und `padding` die `width` und `height` eines Elements nicht beeinflussen, verwende die CSS-Eigenschaft `box-sizing: border-box`. Dabei werden `padding` und `border` in die Berechnung von `width` und `height` einbezogen. Soll ein Element den `box-sizing`-Wert seines übergeordneten Elements übernehmen, verwende `box-sizing: inherit`.

Das folgende Beispiel zeigt die Eigenschaft `box-sizing` mit zwei `div`-Elementen:

```html
<div class="box">border-box</div>
<div class="box content-box">content-box</div>
```

```css
*,
*::before,
*::after {
  box-sizing: inherit;
}

.box {
  display: inline-block;
  width: 120px;
  height: 120px;
  padding: 8px;
  margin: 8px;
  background: #f24333;
  color: white;
  border: 1px solid #ba1b1d;
  border-radius: 4px;
  box-sizing: border-box;
}

.content-box {
  box-sizing: content-box;
}
```

Im Beispiel verwendet das erste `div`-Element `box-sizing: border-box`, das zweite `div`-Element dagegen `box-sizing: content-box`.

Klicke unten rechts auf 'Go Live', um den Webdienst auf Port 8080 zu starten. Aktualisiere anschließend den Tab **Web 8080**, um die Webseite in der Vorschau zu sehen.
