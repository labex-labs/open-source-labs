# 실제 계수와 추정 계수 그래프로 비교

이 단계에서는 실제 가중치와 모델이 추정한 가중치를 그래프로 나타냅니다. 히트맵의 각 행에서 정보를 제공하는 특징이 소수에 불과한 모습을 비교해 보세요.

```python
import matplotlib.pyplot as plt
import seaborn as sns
from matplotlib.colors import SymLogNorm

plt.figure(figsize=(10, 6))
ax = sns.heatmap(
    df.T,
    norm=SymLogNorm(linthresh=10e-4, vmin=-80, vmax=80),
    cbar_kws={"label": "coefficients' values"},
    cmap="seismic_r",
)
plt.ylabel("linear model")
plt.xlabel("coefficients")
plt.tight_layout(rect=(0, 0, 1, 0.95))
_ = plt.title("Models' coefficients")
```
