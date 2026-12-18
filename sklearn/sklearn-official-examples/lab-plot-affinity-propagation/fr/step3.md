# Calculer la propagation d'affinités

Dans cette étape, vous allez ajuster le modèle `AffinityPropagation` de `sklearn.cluster` et afficher plusieurs mesures de qualité du regroupement. Définissez `preference` sur `-50`. Ce paramètre influe sur la probabilité qu'un point devienne un centre de groupe. Des valeurs de `preference` plus élevées favorisent généralement un plus grand nombre de centres, sans fixer un nombre exact de groupes. Si un avertissement de non-convergence apparaît, vérifiez l'ajustement du modèle avant d'interpréter les étiquettes.

```python
af = AffinityPropagation(preference=-50, random_state=0).fit(X)
cluster_centers_indices = af.cluster_centers_indices_
labels = af.labels_

n_clusters_ = len(cluster_centers_indices)

print("Estimated number of clusters: %d" % n_clusters_)
print("Homogeneity: %0.3f" % metrics.homogeneity_score(labels_true, labels))
print("Completeness: %0.3f" % metrics.completeness_score(labels_true, labels))
print("V-measure: %0.3f" % metrics.v_measure_score(labels_true, labels))
print("Adjusted Rand Index: %0.3f" % metrics.adjusted_rand_score(labels_true, labels))
print(
    "Adjusted Mutual Information: %0.3f"
    % metrics.adjusted_mutual_info_score(labels_true, labels)
)
print(
    "Silhouette Coefficient: %0.3f"
    % metrics.silhouette_score(X, labels, metric="sqeuclidean")
)
```
