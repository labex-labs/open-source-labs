# Choisir un seuil pour regrouper les variables en clusters

Dans cette étape, vous allez couper le dendrogramme à la distance `0.2` et conserver la première variable de chaque cluster. Ajustez une nouvelle forêt aléatoire à partir de ces colonnes. Comparez la précision affichée à celle du modèle complet, sur le même découpage entraînement/test. Un score similaire sur ce découpage ne garantit pas le même résultat sur de nouvelles données.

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
