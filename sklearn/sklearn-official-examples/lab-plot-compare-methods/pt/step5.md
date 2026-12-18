# Incorporação Espectral para Redução de Dimensionalidade Não Linear

Nesta etapa, você usará a incorporação espectral. Ela usa autovetores de um Laplaciano de grafo para representar os pontos em duas dimensões.

```python
spectral = manifold.SpectralEmbedding(
    n_components=n_components, n_neighbors=n_neighbors, random_state=0
)
S_spectral = spectral.fit_transform(S_points)
```
