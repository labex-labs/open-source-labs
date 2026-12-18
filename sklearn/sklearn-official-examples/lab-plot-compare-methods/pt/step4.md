# Escalonamento Multidimensional

Nesta etapa, você executará o escalonamento multidimensional (MDS). Ele tenta preservar as distâncias entre pares de pontos. O limite de iterações restringe a computação e pode encerrá-la antes da convergência.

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
