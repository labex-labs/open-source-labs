# 특징을 군집으로 묶을 임계값 선택

이 단계에서는 덴드로그램을 거리 `0.2`에서 자르고 각 군집의 첫 번째 특징을 남깁니다. 선택한 열만 사용해 새 랜덤 포레스트 모델을 적합하세요. 출력된 정확도를 같은 테스트 분할에서 전체 특징을 사용한 모델의 정확도와 비교합니다. 이 분할에서 점수가 비슷하더라도 새 데이터에서 같은 결과가 나온다는 보장은 없습니다.

```python
cluster_ids = hierarchy.fcluster(dist_linkage, 0.2, criterion="distance")
cluster_id_to_feature_ids = defaultdict(list)
for idx, cluster_id in enumerate(cluster_ids):
    cluster_id_to_feature_ids[cluster_id].append(idx)
selected_features = [v[0] for v in cluster_id_to_feature_ids.values()]

X_train_sel = X_train[:, selected_features]
X_test_sel = X_test[:, selected_features]

clf_sel = RandomForestClassifier(n_estimators=100, random_state=42)
clf_sel.fit(X_train_sel, y_train)
print(
    "Accuracy on test data with features removed: {:.2f}".format(
        clf_sel.score(X_test_sel, y_test)
    )
)
```
