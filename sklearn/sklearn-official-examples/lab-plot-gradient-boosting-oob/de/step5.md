# Ergebnisse darstellen

In diesem Schritt vergleichen Sie die Validierungskurve mit dem OOB-Verlust, den das erste Modell aufgezeichnet hat. Ein kleinerer Log-Loss ist besser. Die OOB-Kurve kann schwanken, weil für die Auswertung in jeder Stufe eine andere Teilmenge verwendet wird. Die gestrichelte Linie markiert die per Kreuzvalidierung ausgewählte Stufe.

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
