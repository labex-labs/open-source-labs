# Affinity Propagation berechnen

In diesem Schritt passt du `AffinityPropagation` aus `sklearn.cluster` an die Daten an und gibst mehrere Qualitätsmaße für das Clustering aus. Setze `preference` auf `-50`. Dieser Parameter beeinflusst, wie wahrscheinlich ein Punkt zum Clusterzentrum wird. Höhere Werte von `preference` begünstigen im Allgemeinen mehr Clusterzentren. Der Parameter legt keine exakte Anzahl von Clustern fest. Falls eine Konvergenzwarnung erscheint, prüfe das Ergebnis des Fits, bevor du die Labels interpretierst.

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
