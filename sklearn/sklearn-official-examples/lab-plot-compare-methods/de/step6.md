# t-verteilte stochastische Nachbarschaftseinbettung

In diesem Schritt berechnen Sie eine t-SNE-Einbettung und stellen alle acht Ergebnisse dar. Die Farben zeigen die ursprüngliche Position entlang der S-Kurve. Achten Sie auf sanfte Farbübergänge zwischen benachbarten Punkten. Die Achsen verschiedener Einbettungen müssen nicht in dieselbe Richtung zeigen. Interpretieren Sie Abstände zwischen getrennten Gruppen in t-SNE nicht als ursprüngliche Abstände.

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
