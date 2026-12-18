# Plotar a Log-verossimilhança Marginal

Nesta etapa, você plotará as estimativas da log-verossimilhança marginal registradas durante o ajuste. As curvas podem ter comprimentos diferentes porque os estimadores podem parar antes de atingir o limite de iterações.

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
