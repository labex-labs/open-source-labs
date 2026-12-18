# 多重共線性を持つ特徴量を処理する

このステップでは、学習セットから計算したスピアマン順位相関係数の絶対値を使って特徴量をグループ化します。強い正の相関でも強い負の相関でも、距離は小さくなります。デンドログラムとヒートマップを比べてください。ヒートマップには、同じ順序で符号付き相関が表示されます。

```python
fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(12, 8))
corr = spearmanr(X_train).correlation

# Ensure the correlation matrix is symmetric
corr = (corr + corr.T) / 2
np.fill_diagonal(corr, 1)

# We convert the correlation matrix to a distance matrix before performing
# hierarchical clustering with average linkage.
distance_matrix = 1 - np.abs(corr)
dist_linkage = hierarchy.average(squareform(distance_matrix))
dendro = hierarchy.dendrogram(
    dist_linkage, labels=data.feature_names.tolist(), ax=ax1, leaf_rotation=90
)
dendro_idx = np.arange(0, len(dendro["ivl"]))

ax2.imshow(corr[dendro["leaves"], :][:, dendro["leaves"]])
ax2.set_xticks(dendro_idx)
ax2.set_yticks(dendro_idx)
ax2.set_xticklabels(dendro["ivl"], rotation="vertical")
ax2.set_yticklabels(dendro["ivl"])
fig.tight_layout()
plt.show()
```
