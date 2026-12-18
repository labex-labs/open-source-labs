# 주변 로그 가능도 그래프

이 단계에서는 모델 적합 중 기록한 주변 로그 가능도 추정값을 그래프로 나타냅니다. 추정기가 반복 한도에 도달하기 전에 멈출 수 있으므로 두 곡선의 길이가 다를 수 있습니다.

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
