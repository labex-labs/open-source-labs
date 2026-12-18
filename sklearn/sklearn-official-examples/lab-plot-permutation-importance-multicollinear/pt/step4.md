# Escolher um Limiar para Agrupar Características em Clusters

Nesta etapa, você cortará o dendrograma na distância `0.2` e manterá a primeira característica de cada cluster. Ajuste uma nova floresta aleatória usando essas colunas. Compare a acurácia impressa com a do modelo completo usando a mesma divisão de teste. Uma pontuação semelhante nessa divisão não garante o mesmo resultado em dados novos.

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
