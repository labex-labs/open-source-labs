# Isomap-Einbettung

In diesem Schritt führen Sie Isomap aus. Das Verfahren schätzt Abstände entlang der Mannigfaltigkeit anhand von Pfaden in einem Nachbarschaftsgraphen. Der Wert `p=1` wählt für die lokale Metrik den Manhattan-Abstand.

```python
isomap = manifold.Isomap(n_neighbors=n_neighbors, n_components=n_components, p=1)
S_isomap = isomap.fit_transform(S_points)
```
