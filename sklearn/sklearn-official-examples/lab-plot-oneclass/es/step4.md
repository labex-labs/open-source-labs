# Visualizar los resultados

En este paso visualizarás los puntos de entrenamiento, los puntos de prueba regulares y las anomalías simuladas. La línea de color rojo oscuro marca una puntuación de decisión igual a cero. La leyenda identifica el límite aprendido, las observaciones de entrenamiento, las nuevas observaciones regulares y las nuevas observaciones anormales. Observa dónde quedan los puntos dorados respecto a esa línea y consulta debajo del gráfico los recuentos de errores; los denominadores corresponden a cada conjunto: 200 puntos de entrenamiento, 40 observaciones regulares y 20 anomalías simuladas.

```python
# Visualize the results
xx, yy = np.meshgrid(np.linspace(-5, 5, 500), np.linspace(-5, 5, 500))
Z = clf.decision_function(np.c_[xx.ravel(), yy.ravel()])
Z = Z.reshape(xx.shape)

plt.title("Novelty Detection")
plt.contourf(xx, yy, Z, levels=np.linspace(Z.min(), 0, 7), cmap=plt.cm.PuBu)
plt.contour(xx, yy, Z, levels=[0], linewidths=2, colors="darkred")
plt.contourf(xx, yy, Z, levels=[0, Z.max()], colors="palevioletred")

s = 40
b1 = plt.scatter(X_train[:, 0], X_train[:, 1], c="white", s=s, edgecolors="k")
b2 = plt.scatter(X_test[:, 0], X_test[:, 1], c="blueviolet", s=s, edgecolors="k")
c = plt.scatter(X_outliers[:, 0], X_outliers[:, 1], c="gold", s=s, edgecolors="k")
plt.axis("tight")
plt.xlim((-5, 5))
plt.ylim((-5, 5))
plt.legend(
    [Line2D([], [], color="darkred", linewidth=2), b1, b2, c],
    [
        "learned frontier",
        "training observations",
        "new regular observations",
        "new abnormal observations",
    ],
    loc="upper left",
    fontsize=11,
)
plt.xlabel(
    "error train: %d/200 ; errors novel regular: %d/40 ; errors novel abnormal: %d/20"
    % (n_error_train, n_error_test, n_error_outliers)
)
plt.show()
```
