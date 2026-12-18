# t-분포 확률적 이웃 임베딩

이 단계에서는 t-SNE 임베딩을 계산하고 여덟 가지 결과를 모두 그래프로 그립니다. 색은 S-곡선을 따라 원래 점이 놓인 위치를 나타냅니다. 이웃한 점들 사이에서 색이 부드럽게 변하는지 살펴보세요. 임베딩마다 축의 방향은 서로 다를 수 있습니다. t-SNE에서 떨어져 있는 군집 사이의 거리를 원래 공간의 거리로 해석하지 마세요.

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
