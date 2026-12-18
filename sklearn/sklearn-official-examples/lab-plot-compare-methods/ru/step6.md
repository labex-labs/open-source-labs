# Стохастическое вложение соседей t-распределением

На этом шаге вычислите встраивание t-SNE и постройте графики всех восьми результатов. Цвет показывает исходное положение точки вдоль S-образной кривой. Ищите плавные переходы цвета между соседними точками. Оси разных встраиваний могут быть направлены по-разному. Не трактуйте расстояния между раздельными группами на графике t-SNE как исходные расстояния.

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
