# Incorporação por t-SNE

Nesta etapa, você calculará uma incorporação t-SNE e plotará os oito resultados. As cores representam a posição original ao longo da curva S. Observe as transições suaves de cor entre pontos vizinhos. Os eixos das diferentes incorporações não precisam apontar na mesma direção. Não interprete as distâncias entre grupos separados no t-SNE como se fossem as distâncias originais.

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
