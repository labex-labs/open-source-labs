# Embedding espectral para la reducción dimensional no lineal

En este paso usarás embedding espectral, que representa los puntos en dos dimensiones mediante los vectores propios del laplaciano de un grafo.

```python
spectral = manifold.SpectralEmbedding(
    n_components=n_components, n_neighbors=n_neighbors, random_state=0
)
S_spectral = spectral.fit_transform(S_points)
```
