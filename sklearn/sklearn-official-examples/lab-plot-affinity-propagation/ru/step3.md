# Настройка Affinity Propagation

На этом шаге обучим `AffinityPropagation` из `sklearn.cluster` и выведем несколько метрик качества кластеризации. Зададим `preference` равным `-50`. Этот параметр влияет на вероятность того, что точка станет центром кластера. Более высокие значения `preference` обычно способствуют выбору большего числа центров, но не задают точное количество кластеров. Если появится предупреждение о сходимости, проверьте результат обучения, прежде чем интерпретировать метки.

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
