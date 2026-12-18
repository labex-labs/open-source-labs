# Estimer le meilleur nombre d'étapes par validation croisée

Dans cette étape, vous allez utiliser cinq plis stratifiés du jeu d'entraînement. Chaque modèle fournit des probabilités après chaque étape. Calculez la perte logarithmique moyenne sur les plis de validation pour chaque étape et choisissez celle où elle est minimale. Ajoutez un à l'indice du tableau pour obtenir le nombre d'arbres.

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
