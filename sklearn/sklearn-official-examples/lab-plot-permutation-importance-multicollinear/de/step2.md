# Merkmalswichtigkeit darstellen

In diesem Schritt vergleichen Sie die baumbasierte Merkmalswichtigkeit mit der Permutationswichtigkeit, die anhand der Trainingsdaten berechnet wird. Die Boxplots zeigen, wie sich der Score verändert, wenn jeweils ein einzelnes Merkmal zufällig permutiert wird. Selbst bei hoher Testgenauigkeit können die Abnahmen gering sein, wenn ein anderes Merkmal ähnliche Informationen enthält.

```python
result = permutation_importance(clf, X_train, y_train, n_repeats=10, random_state=42)
perm_sorted_idx = result.importances_mean.argsort()

tree_importance_sorted_idx = np.argsort(clf.feature_importances_)
tree_indices = np.arange(0, len(clf.feature_importances_)) + 0.5

fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(12, 8))
ax1.barh(tree_indices, clf.feature_importances_[tree_importance_sorted_idx], height=0.7)
ax1.set_yticks(tree_indices)
ax1.set_yticklabels(data.feature_names[tree_importance_sorted_idx])
ax1.set_ylim((0, len(clf.feature_importances_)))
ax2.boxplot(
    result.importances[perm_sorted_idx].T,
    vert=False,
    tick_labels=data.feature_names[perm_sorted_idx],
)
fig.tight_layout()
plt.show()
```
