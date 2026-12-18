# Graficar la log-verosimilitud marginal

En este paso representarás las estimaciones de la log-verosimilitud marginal registradas durante el ajuste. Las curvas pueden tener longitudes distintas porque los estimadores pueden detenerse antes de alcanzar el límite de iteraciones.

```python
import numpy as np

plt.figure()
ard_scores = np.array(ard.scores_)
brr_scores = np.array(brr.scores_)
plt.plot(ard_scores, color="navy", label="ARD")
plt.plot(brr_scores, color="red", label="BayesianRidge")
plt.ylabel("Log-likelihood")
plt.xlabel("Iterations")
plt.xlim(left=0)
plt.legend()
_ = plt.title("Models log-likelihood")
```
