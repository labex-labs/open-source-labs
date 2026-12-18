# Спектральное встраивание для нелинейного снижения размерности

На этом шаге примените спектральное встраивание. Оно использует собственные векторы лапласиана графа, чтобы представить точки в двумерном пространстве.

```python
spectral = manifold.SpectralEmbedding(
    n_components=n_components, n_neighbors=n_neighbors, random_state=0
)
S_spectral = spectral.fit_transform(S_points)
```
