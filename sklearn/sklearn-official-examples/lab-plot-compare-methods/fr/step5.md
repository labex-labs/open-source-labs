# Plongement spectral pour la réduction de dimension non linéaire

Dans cette étape, vous allez utiliser le plongement spectral. Il représente les points en deux dimensions à l'aide des vecteurs propres du laplacien du graphe.

```python
spectral = manifold.SpectralEmbedding(
    n_components=n_components, n_neighbors=n_neighbors, random_state=0
)
S_spectral = spectral.fit_transform(S_points)
```
