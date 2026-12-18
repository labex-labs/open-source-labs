# Graficar los resultados

En este paso compararás la curva de validación con la pérdida OOB registrada por el primer modelo. Una pérdida logarítmica menor es mejor. La curva OOB puede fluctuar porque cada etapa utiliza un subconjunto distinto para la evaluación. La línea discontinua marca la etapa seleccionada mediante validación cruzada.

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
