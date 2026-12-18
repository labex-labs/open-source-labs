# Ajustar o Classificador com Estimativas OOB

Nesta etapa, você ajustará `GradientBoostingClassifier` ao conjunto de treinamento. Com `subsample=0.7`, cada estágio usa 70% das linhas de treinamento. As demais linhas daquele estágio fornecem uma estimativa de perda out-of-bag (OOB). Esses subconjuntos mudam entre os estágios.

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
