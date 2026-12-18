# Positionnement multidimensionnel

Dans cette étape, vous allez exécuter le positionnement multidimensionnel (MDS). Il tente de préserver les distances entre les paires de points. La limite d'itérations borne le calcul et peut l'arrêter avant la convergence.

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
