# Wahre und geschätzte Koeffizienten darstellen

In diesem Schritt stellen Sie die tatsächlichen und geschätzten Gewichte dar. Vergleichen Sie die Zeilen der Heatmap und beachten Sie, dass nur wenige der Merkmale informativ sind.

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
