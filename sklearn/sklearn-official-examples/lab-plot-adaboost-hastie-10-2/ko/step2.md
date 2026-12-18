# 이산 SAMME 및 실수형 SAMME.R을 사용한 AdaBoost

이 단계에서는 같은 학습 데이터와 결정 스텀프를 사용해 이산 `SAMME` 분류기와 실수형 `SAMME.R` 분류기를 적합합니다. 이 scikit-learn 버전에서는 실수형 알고리즘에 관한 지원 중단 경고가 발생하는 것이 정상입니다.

```python
from sklearn.ensemble import AdaBoostClassifier

ada_discrete = AdaBoostClassifier(
    estimator=dt_stump,
    learning_rate=learning_rate,
    n_estimators=n_estimators,
    algorithm="SAMME",
    random_state=1,
)
ada_discrete.fit(X_train, y_train)

ada_real = AdaBoostClassifier(
    estimator=dt_stump,
    learning_rate=learning_rate,
    n_estimators=n_estimators,
    algorithm="SAMME.R",
    random_state=1,
)
ada_real.fit(X_train, y_train)
```
