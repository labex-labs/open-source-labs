# 오차 막대 플롯

각 점에는 가로 및 세로 오차 막대가 있습니다. 로그 눈금을 사용하는 y축에서 `ax4.set_ylim(bottom=0.1)`은 표시 범위의 하한을 설정합니다. 하한 아래의 오차 막대는 보이지 않지만 원본 데이터는 그대로 유지됩니다.

```python
import matplotlib.pyplot as plt
import numpy as np

# Data for plotting
x = 10.0**np.linspace(0.0, 2.0, 20)
y = x**2.0

# Create figure
fig, ax4 = plt.subplots()

# Set x-axis and y-axis to logarithmic scale
ax4.set_xscale("log", nonpositive='clip')
ax4.set_yscale("log", nonpositive='clip')

# Plot data with error bars
ax4.errorbar(x, y, xerr=0.1 * x, yerr=5.0 + 0.75 * y)

# Set title and y-axis limit
ax4.set(title='Errorbars Plot')
ax4.set_ylim(bottom=0.1)

# Display plot
plt.show()
```
