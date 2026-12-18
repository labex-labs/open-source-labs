# 选择阈值，将特征分组为簇

在本步骤中，你将按距离 `0.2` 切分树状图，并保留每个簇中的第一个特征。使用这些列重新拟合一个随机森林。将打印出的准确率与使用完整特征的模型在同一测试集上的准确率进行比较。在这次数据划分上得分相近，并不能保证模型在新数据上也会得到相同结果。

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
