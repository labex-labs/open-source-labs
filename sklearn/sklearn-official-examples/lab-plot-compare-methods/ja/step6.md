# T分布確率的近傍埋め込み

このステップではt-SNEで埋め込みを計算し、8種類の結果をすべてプロットします。色はS字カーブ上での元の位置を表します。近傍同士で色が滑らかに変化するかを確認してください。各埋め込みの軸が同じ方向を向くとは限りません。また、t-SNEで離れて表示されたグループ間の距離を、元データの距離として解釈しないでください。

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
