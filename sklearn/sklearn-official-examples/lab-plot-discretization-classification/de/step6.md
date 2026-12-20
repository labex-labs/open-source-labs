# Ergebnisse visualisieren

In diesem Schritt werden wir die Ergebnisse des Feature-Diskretisierungsprozesses visualisieren. Wir werden die Klassifikationsgenauigkeit auf dem Testset für jeden Klassifizierer und Datensatz plotten.

```python
plt.tight_layout()

# Add suptitles above the figure
plt.subplots_adjust(top=0.90)
suptitles = [
    "Linear classifiers",
    "Feature discretization and linear classifiers",
    "Non-linear classifiers",
]
for i, suptitle in zip([1, 3, 5], suptitles):
    ax = axes[0, i]
    ax.text(
        1.05,
        1.25,
        suptitle,
        transform=ax.transAxes,
        horizontalalignment="center",
        size="x-large",
    )
plt.show()
```
