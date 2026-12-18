# Tracer la log-vraisemblance marginale

Dans cette étape, vous allez tracer les estimations de la log-vraisemblance marginale enregistrées pendant l'ajustement. Les courbes peuvent avoir des longueurs différentes, car les estimateurs peuvent s'arrêter avant d'atteindre la limite d'itérations.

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
