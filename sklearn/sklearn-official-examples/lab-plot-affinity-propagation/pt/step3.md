# Calcular Afinidade por Propagação

Nesta etapa, você ajustará `AffinityPropagation` de `sklearn.cluster` e exibirá várias métricas da qualidade do agrupamento. Defina `preference` como `-50`. Esse parâmetro influencia a probabilidade de um ponto se tornar um centro de cluster. Valores mais altos de `preference` geralmente favorecem mais centros, mas não determinam uma quantidade exata de clusters. Se aparecer um aviso de convergência, verifique o ajuste do modelo antes de interpretar os rótulos.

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
