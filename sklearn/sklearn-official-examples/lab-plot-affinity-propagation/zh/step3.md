# 计算亲和传播

在本步骤中，你将使用 `sklearn.cluster` 中的 `AffinityPropagation` 拟合模型，并打印多项聚类质量指标。将 `preference` 设为 `-50`。该参数会影响某个点成为聚类中心的可能性。较高的 `preference` 通常更倾向于产生更多聚类中心，但它不能指定一个确切的聚类数量。如果出现收敛警告，请先检查拟合结果，再解读标签。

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
