# Fit Classifier with OOB Estimates

In this step, you will fit `GradientBoostingClassifier` to the training set. With `subsample=0.7`, each stage uses 70% of the training rows. The other rows at that stage provide an out-of-bag (OOB) loss estimate. These subsets change across stages.

```python
from sklearn.ensemble import GradientBoostingClassifier

params = {
    "n_estimators": 100,
    "learning_rate": 0.1,
    "subsample": 0.7,
    "max_depth": 3,
    "min_samples_leaf": 1,
    "random_state": 1
}

clf = GradientBoostingClassifier(**params)
clf.fit(X_train, y_train)
print(len(clf.oob_scores_))
```
