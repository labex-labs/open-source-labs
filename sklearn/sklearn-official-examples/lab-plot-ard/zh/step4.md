# 绘制边际对数似然

在本步骤中，你将绘制拟合过程中记录的边际对数似然估计值。由于不同估计器可能在达到迭代上限前停止，因此曲线长度可能不同。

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
