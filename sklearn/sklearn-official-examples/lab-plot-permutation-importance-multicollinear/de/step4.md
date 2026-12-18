# Schwellenwert für die Gruppierung von Merkmalen in Cluster auswählen

In diesem Schritt schneiden Sie das Dendrogramm bei einem Abstand von `0.2` und behalten jeweils das erste Merkmal jedes Clusters bei. Trainieren Sie mit diesen Spalten einen neuen Random Forest. Vergleichen Sie die ausgegebene Genauigkeit mit der des vollständigen Modells auf derselben Testaufteilung. Ein ähnlicher Score auf dieser Aufteilung garantiert nicht dasselbe Ergebnis für neue Daten.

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
