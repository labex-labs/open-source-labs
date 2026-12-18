# Lokal lineare Einbettungen

In diesem Schritt führen Sie vier Varianten der lokal linearen Einbettung (LLE) aus. Jede nutzt benachbarte Punkte, um eine Darstellung in niedrigerer Dimension zu lernen. Vergleichen Sie im abschließenden Diagramm die Standardvariante sowie die Ausrichtung lokaler Tangentialräume (LTSA), die Hessian- und die modifizierte Variante.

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
