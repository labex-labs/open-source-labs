# Lidar com Características Multicolineares

Nesta etapa, você agrupará características usando as correlações absolutas de postos de Spearman calculadas no conjunto de treinamento. Correlações positivas e negativas fortes produzem distâncias pequenas. Compare o dendrograma com o mapa de calor, que mostra as correlações com sinal na mesma ordem.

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
