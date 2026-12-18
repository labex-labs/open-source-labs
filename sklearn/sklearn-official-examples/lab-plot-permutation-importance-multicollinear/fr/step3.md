# Traiter les variables multicolinéaires

Dans cette étape, vous allez regrouper les variables à partir des valeurs absolues des corrélations de rang de Spearman calculées sur le jeu d'entraînement. Les corrélations fortement positives comme fortement négatives correspondent toutes deux à de faibles distances. Comparez le dendrogramme à la carte thermique, qui affiche les corrélations avec leur signe, dans le même ordre.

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
