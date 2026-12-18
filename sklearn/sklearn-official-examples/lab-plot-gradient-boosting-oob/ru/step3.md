# Выбор оптимального числа этапов с помощью кросс-валидации

На этом шаге разделите обучающую выборку на пять стратифицированных фолдов. Каждая модель выдаёт вероятности после каждого этапа. Рассчитайте средние потери log loss на проверочных фолдах для каждого этапа и выберите этап с наименьшим значением. Чтобы получить число деревьев, прибавьте единицу к индексу массива.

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
