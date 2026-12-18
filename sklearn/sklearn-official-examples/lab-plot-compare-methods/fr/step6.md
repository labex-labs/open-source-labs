# t-SNE (plongement de voisinage stochastique à distribution t)

Dans cette étape, vous allez calculer un plongement t-SNE et tracer les huit résultats. Les couleurs indiquent la position d'origine le long de la courbe en S. Repérez les transitions de couleur progressives entre voisins. Les axes des différents plongements ne sont pas nécessairement orientés dans la même direction. Avec t-SNE, n'interprétez pas les distances entre groupes séparés comme les distances d'origine.

```python
t_sne = manifold.TSNE(
    n_components=n_components,
    perplexity=30,
    init="random",
    max_iter=750,
    random_state=0,
)
S_t_sne = t_sne.fit_transform(S_points)

embeddings = [
    ("LLE", S_standard), ("LTSA", S_ltsa),
    ("Hessian LLE", S_hessian), ("Modified LLE", S_mod),
    ("Isomap", S_isomap), ("MDS", S_scaling),
    ("Spectral", S_spectral), ("t-SNE", S_t_sne),
]
fig, axes = plt.subplots(2, 4, figsize=(13, 6))
for ax, (title, points) in zip(axes.flat, embeddings):
    ax.scatter(points[:, 0], points[:, 1], c=S_color, s=5, cmap="viridis")
    ax.set_title(title)
    ax.set_axis_off()
fig.tight_layout()
plt.show()
```
