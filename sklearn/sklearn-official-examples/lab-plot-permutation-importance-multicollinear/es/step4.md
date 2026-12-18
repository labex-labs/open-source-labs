# Elegir un umbral para agrupar las características en clusters

En este paso cortarás el dendrograma a una distancia de `0.2` y conservarás la primera característica de cada grupo. Ajusta un bosque aleatorio nuevo con esas columnas. Compara la exactitud impresa con la del modelo completo usando la misma división entre entrenamiento y prueba. Obtener una puntuación similar en esta división no garantiza el mismo resultado con datos nuevos.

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
