# Multidimensional Scaling

In this step, you will run multidimensional scaling (MDS). It tries to preserve pairwise distances between points. The iteration limit bounds the computation and may stop it before convergence.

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
