# Plotar os Resultados

Nesta etapa, você comparará a curva de validação com a perda OOB registrada pelo primeiro modelo. Uma perda logarítmica menor é melhor. A curva OOB pode oscilar porque cada estágio usa um subconjunto diferente para avaliação. A linha tracejada marca o estágio escolhido pela validação cruzada.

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
