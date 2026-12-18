# Estimar o Melhor Número de Iterações usando Validação Cruzada

Nesta etapa, você usará cinco partições estratificadas do conjunto de treinamento. Cada modelo produz probabilidades após cada estágio. Calcule a perda logarítmica média de validação em cada estágio e escolha o menor valor. Some 1 ao índice do array para obter o número de árvores.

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
