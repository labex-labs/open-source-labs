# Marginale Log-Likelihood darstellen

In diesem Schritt stellen Sie die während der Anpassung aufgezeichneten Schätzwerte der marginalen Log-Likelihood dar. Die Kurven können unterschiedlich lang sein, weil die Schätzer vor Erreichen der Iterationsgrenze abbrechen können.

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
