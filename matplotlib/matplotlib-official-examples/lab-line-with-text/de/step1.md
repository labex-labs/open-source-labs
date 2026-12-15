# Eine Linie beschriften

Führen Sie das Beispiel in einer Zelle von `line-with-text.ipynb` aus. Suchen Sie die rote Beschriftung am letzten Punkt.

```python
%run line-with-text.py
```

Öffnen Sie `line-with-text.py` und suchen Sie die Klasse `MyLine`, die von `Line2D` erbt. Die Methode `set_data` verschiebt den Text zum letzten Punkt. Die Methode `draw` zeichnet zuerst die Linie und dann den Text. Probieren Sie in einer neuen Zelle eine kürzere Linie aus.

```python
line.set_data([0.1, 0.4, 0.7], [0.2, 0.8, 0.3])
assert line.text.get_position() == (0.7, 0.3)
display(fig)
```

Die Beschriftung sollte knapp rechts oberhalb von (0.7, 0.3) stehen. Ändern Sie den letzten Punkt und führen Sie die Zelle erneut aus. Folgt die Beschriftung dem Punkt?
