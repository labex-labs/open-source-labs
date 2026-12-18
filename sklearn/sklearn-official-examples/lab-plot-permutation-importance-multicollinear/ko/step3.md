# 다중공선성 특징 처리

이 단계에서는 학습 세트에서 계산한 Spearman 순위 상관계수의 절댓값을 사용해 특징을 그룹화합니다. 강한 양의 상관관계와 강한 음의 상관관계는 모두 작은 거리로 나타납니다. 덴드로그램을 히트맵과 비교해 보세요. 히트맵은 같은 순서로 부호가 포함된 상관계수를 보여줍니다.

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
