# Beispieldaten generieren

In diesem Schritt erzeugst du mit der Funktion `make_blobs` aus dem Modul `sklearn.datasets` einen Beispieldatensatz. `make_blobs` erstellt Punkte in einem n-dimensionalen Raum, wobei jeder Punkt zu einem von k Clustern gehört. Wir erzeugen einen Datensatz mit 300 Punkten in einem zweidimensionalen Raum, drei Clustern und einer Standardabweichung von 0.5.

```python
centers = [[1, 1], [-1, -1], [1, -1]]
X, labels_true = make_blobs(
    n_samples=300, centers=centers, cluster_std=0.5, random_state=0
)
```
