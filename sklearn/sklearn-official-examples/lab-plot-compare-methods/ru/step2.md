# Локально-линейное встраивание

На этом шаге запустите четыре варианта локально-линейного встраивания (LLE). Каждый вариант использует соседние точки, чтобы найти их представление в пространстве меньшей размерности. Сравните стандартный метод, выравнивание локального касательного пространства, метод Гессе и модифицированный вариант на итоговом графике.

```python
params = {
    "n_neighbors": n_neighbors,
    "n_components": n_components,
    "eigen_solver": "auto",
    "random_state": 0,
}

lle_standard = manifold.LocallyLinearEmbedding(method="standard", **params)
S_standard = lle_standard.fit_transform(S_points)

lle_ltsa = manifold.LocallyLinearEmbedding(method="ltsa", **params)
S_ltsa = lle_ltsa.fit_transform(S_points)

lle_hessian = manifold.LocallyLinearEmbedding(method="hessian", **params)
S_hessian = lle_hessian.fit_transform(S_points)

lle_mod = manifold.LocallyLinearEmbedding(method="modified", **params)
S_mod = lle_mod.fit_transform(S_points)
```
