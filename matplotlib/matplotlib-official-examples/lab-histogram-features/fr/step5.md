# Personnaliser l'histogramme

Dans cette étape, nous allons personnaliser l'histogramme en ajoutant des étiquettes, un titre et en ajustant la mise en page.

Dans le titre, la chaîne brute préfixée par `r` conserve les barres obliques inverses de `\mu` et `\sigma`. Matplotlib affiche ainsi la moyenne et l’écart type avec les lettres grecques μ et σ.

```python
ax.set_xlabel('Smarts')
ax.set_ylabel('Probability density')
ax.set_title(r'Histogram of IQ: $\mu=100$, $\sigma=15$')
fig.tight_layout()
plt.show()
```
