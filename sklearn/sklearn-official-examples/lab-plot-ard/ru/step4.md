# График предельного логарифма правдоподобия

На этом шаге постройте график оценок предельного логарифма правдоподобия, записанных во время обучения. Кривые могут иметь разную длину: модели способны остановиться до достижения предела числа итераций.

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
