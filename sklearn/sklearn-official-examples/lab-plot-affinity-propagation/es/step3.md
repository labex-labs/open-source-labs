# Calcular la propagación de afinidad

En este paso ajustarás `AffinityPropagation` de `sklearn.cluster` e imprimirás varias medidas de calidad del agrupamiento. Establece `preference` en `-50`. Este parámetro influye en la probabilidad de que un punto se convierta en centro de un grupo. Los valores más altos de `preference` suelen favorecer un mayor número de centros, pero el parámetro no determina una cantidad exacta de grupos. Si aparece una advertencia de que el algoritmo no ha convergido, comprueba el ajuste antes de interpretar las etiquetas.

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
