# Personnalisez l'histogramme

Dans cette étape, nous allons personnaliser l'histogramme en ajoutant des étiquettes, un titre et en ajustant la mise en page.

```python
ax.set_xlabel('Smarts')
ax.set_ylabel('Probability density')
ax.set_title(r'Histogram of IQ: $\mu=100$, $\sigma=15$')
fig.tight_layout()
plt.show()
```
