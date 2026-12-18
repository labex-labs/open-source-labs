# Affinity Propagation を計算する

このステップでは、`sklearn.cluster` の `AffinityPropagation` をデータに適合させ、クラスタリング品質を示す複数の指標を出力します。`preference` を `-50` に設定します。このパラメーターは、各点がクラスタ中心になる可能性に影響します。`preference` の値を大きくすると、一般にクラスタ中心が多くなる傾向がありますが、クラスタ数が特定の値になることを保証するものではありません。収束に関する警告が表示された場合は、ラベルを解釈する前に適合処理の結果を確認してください。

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
