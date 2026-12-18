# Beste Anzahl der Boosting-Stufen per Kreuzvalidierung schätzen

In diesem Schritt verwenden Sie fünf stratifizierte Folds der Trainingsdaten. Jedes Modell liefert nach jeder Stufe Wahrscheinlichkeiten. Berechnen Sie für jede Stufe den mittleren Log-Loss auf den Validierungsdaten und wählen Sie den niedrigsten Wert aus. Addieren Sie eins zum Array-Index, um die Anzahl der Bäume zu erhalten.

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
