# 限界対数尤度をプロットする

このステップでは、フィッティング中に記録された限界対数尤度の推移をプロットします。推定器が反復上限に達する前に停止することがあるため、曲線の長さは異なる場合があります。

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
