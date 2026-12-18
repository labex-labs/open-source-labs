# Выбор порога для группировки признаков в кластеры

На этом шаге разрежьте дендрограмму на расстоянии `0.2` и оставьте первый признак из каждого кластера. Обучите новый случайный лес на выбранных столбцах и сравните его долю верных ответов (accuracy) с полной моделью на той же тестовой выборке. Похожий результат на этом разбиении не гарантирует такого же качества на новых данных.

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
