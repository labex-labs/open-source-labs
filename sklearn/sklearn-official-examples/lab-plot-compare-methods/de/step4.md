# Multidimensionale Skalierung

In diesem Schritt führen Sie die multidimensionale Skalierung (MDS) aus. Sie versucht, die paarweisen Abstände zwischen den Punkten zu erhalten. Die Iterationsgrenze beschränkt den Berechnungsaufwand und kann dazu führen, dass das Verfahren vor der Konvergenz abbricht.

```python
md_scaling = manifold.MDS(
    n_components=n_components,
    max_iter=50,
    n_init=4,
    random_state=0,
    normalized_stress=False,
)
S_scaling = md_scaling.fit_transform(S_points)
```
