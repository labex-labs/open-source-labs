# 특징 중요도 시각화

이 단계에서는 학습 세트에서 트리 기반 특징 중요도와 순열 중요도를 비교합니다. 상자 수염 그림은 한 특징의 값을 섞었을 때 점수가 어떻게 달라지는지 보여줍니다. 테스트 정확도가 높더라도 점수가 조금 낮아질 수 있습니다. 다른 특징이 비슷한 정보를 담고 있을 수 있기 때문입니다.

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
