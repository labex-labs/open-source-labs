# Affinity Propagation 계산

이 단계에서는 `sklearn.cluster`의 `AffinityPropagation`을 데이터에 맞추고, 클러스터링 품질을 나타내는 여러 지표를 출력합니다. `preference`를 `-50`으로 설정합니다. 이 매개변수는 각 점이 클러스터 중심이 될 가능성에 영향을 줍니다. 일반적으로 `preference`가 높을수록 중심이 더 많이 선택되는 경향이 있지만, 정확한 클러스터 수를 지정하지는 않습니다. 수렴 경고가 나타나면 레이블을 해석하기 전에 모델 적합 결과를 확인하세요.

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
