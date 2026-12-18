# Adaboost com SAMME discreto e SAMME.R real

Nesta etapa, você ajustará os classificadores `SAMME` discreto e `SAMME.R` real usando os mesmos dados de treinamento e árvores de decisão de profundidade 1. Nesta versão, é esperado um aviso de descontinuação do algoritmo real.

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
