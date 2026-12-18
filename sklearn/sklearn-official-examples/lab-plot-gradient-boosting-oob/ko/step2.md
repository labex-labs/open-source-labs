# OOB 추정으로 분류기 적합

이 단계에서는 `GradientBoostingClassifier`를 학습 세트에 적합합니다. `subsample=0.7`이면 각 단계에서 학습 행의 70%를 사용합니다. 나머지 행으로 해당 단계의 out-of-bag(OOB) 손실을 추정합니다. 이 하위 집합은 단계마다 달라집니다.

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
