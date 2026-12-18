# Spektrale Einbettung zur nichtlinearen Dimensionsreduktion

In diesem Schritt verwenden Sie die spektrale Einbettung. Sie bildet Punkte mithilfe der Eigenvektoren eines Graph-Laplace-Operators in zwei Dimensionen ab.

```python
spectral = manifold.SpectralEmbedding(
    n_components=n_components, n_neighbors=n_neighbors, random_state=0
)
S_spectral = spectral.fit_transform(S_points)
```
