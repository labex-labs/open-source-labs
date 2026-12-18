# Escalamiento multidimensional

En este paso ejecutarás el escalamiento multidimensional (MDS), que intenta conservar las distancias entre pares de puntos. El límite de iteraciones acota el cálculo y puede detenerlo antes de que converja.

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
