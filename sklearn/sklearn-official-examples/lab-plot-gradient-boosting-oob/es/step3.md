# Estimar el mejor número de iteraciones mediante validación cruzada

En este paso usarás cinco pliegues estratificados del conjunto de entrenamiento. Cada modelo genera probabilidades después de cada etapa. Calcula la pérdida logarítmica de validación media para cada etapa y elige el valor más bajo. Suma uno al índice del array para obtener el número de árboles.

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
