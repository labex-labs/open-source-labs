# クラスタに特徴量をグループ化するための閾値を選ぶ

このステップでは、距離 `0.2` でデンドログラムを切り、各クラスタの最初の特徴量を残します。その列だけを使って、新しいランダムフォレストを学習させます。同じテスト分割に対する精度を、全特徴量を使ったモデルと比較してください。この分割でスコアが近くても、新しいデータで同じ結果になるとは限りません。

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
