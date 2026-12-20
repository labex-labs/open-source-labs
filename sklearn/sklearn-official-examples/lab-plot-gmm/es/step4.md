# Implementar el Modelo Mixtos Gausianos Bayesiano

En este paso, implementaremos el Modelo Mixtos Gausianos Bayesiano utilizando la clase `BayesianGaussianMixture` de scikit-learn. Este modelo tiene una distribución a priori de proceso de Dirichlet que se adapta automáticamente al número de clusters en función de los datos. Ajustaremos el modelo a nuestro conjunto de datos y predeciremos las etiquetas de cluster para cada punto de datos. Finalmente, graficaremos los resultados.

```python
# Create a Bayesian GMM object with 5 components
dpgmm = mixture.BayesianGaussianMixture(n_components=5, covariance_type="full")

# Fit the Bayesian GMM to the data
dpgmm.fit(X)

# Predict the cluster labels
Y_ = dpgmm.predict(X)

# Plot the results
color_iter = ["navy", "c", "cornflowerblue", "gold", "darkorange"]

for i, color in enumerate(color_iter):
    plt.scatter(
        X[Y_ == i, 0], X[Y_ == i, 1], 0.8, color=color, label="Cluster {}".format(i)
    )

plt.legend(loc="best")
plt.title("Bayesian Gaussian Mixture Model with a Dirichlet process prior")
plt.show()
```
