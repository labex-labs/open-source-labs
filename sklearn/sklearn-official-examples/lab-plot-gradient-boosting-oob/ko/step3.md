# 교차 검증으로 최적 반복 횟수 추정

이 단계에서는 학습 세트를 층화된 5개 폴드로 나눕니다. 각 모델은 단계마다 확률을 출력합니다. 각 단계의 검증 로그 손실 평균을 계산해 가장 낮은 값을 선택합니다. 배열 인덱스에 1을 더하면 트리 개수가 됩니다.

```python
from sklearn.metrics import log_loss
from sklearn.model_selection import StratifiedKFold

folds = StratifiedKFold(n_splits=5, shuffle=True, random_state=1)
losses = []
for train, valid in folds.split(X_train, y_train):
    model = GradientBoostingClassifier(**params)
    model.fit(X_train[train], y_train[train])
    losses.append([
        log_loss(y_train[valid], probabilities)
        for probabilities in model.staged_predict_proba(X_train[valid])
    ])

cv_scores = np.mean(losses, axis=0)
best_n_estimators = int(np.argmin(cv_scores)) + 1
print("Selected stages:", best_n_estimators)
```
