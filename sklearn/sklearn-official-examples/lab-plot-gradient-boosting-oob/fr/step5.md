# Tracer les résultats

Dans cette étape, vous allez comparer la courbe de validation à la perte OOB enregistrée par le premier modèle. Une perte logarithmique plus faible est préférable. La courbe OOB peut fluctuer, car chaque étape utilise un sous-ensemble différent pour l'évaluation. La ligne en pointillés indique l'étape choisie par validation croisée.

```python
import matplotlib.pyplot as plt

stages = np.arange(1, params["n_estimators"] + 1)
plt.figure(figsize=(10, 5))
plt.plot(stages, cv_scores, label="Five-fold CV")
plt.plot(stages, clf.oob_scores_, label="OOB")
plt.axvline(best_n_estimators, color="red", linestyle="--", label="CV choice")
plt.xlabel("Number of iterations")
plt.ylabel("Log loss")
plt.legend()
plt.show()
```
