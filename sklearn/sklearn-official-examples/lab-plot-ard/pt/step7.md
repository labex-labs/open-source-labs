# Plotar Previsões Polinomiais e Incerteza

Nesta etapa, você sombreará uma unidade de desvio padrão preditivo acima e abaixo de cada média. Compare ambas as curvas com a função subjacente, sobretudo além do maior valor de entrada usado no treinamento. Mesmo um ajuste próximo dentro do intervalo observado pode extrapolar mal.

```python
plt.figure()
ax = sns.scatterplot(
    data=full_data, x="input_feature", y="target", color="black", alpha=0.75
)
ax.plot(X_plot, y_plot, color="black", label="Ground Truth")
ax.plot(X_plot, y_brr, color="red", label="BayesianRidge with polynomial features")
ax.plot(X_plot, y_ard, color="navy", label="ARD with polynomial features")
ax.fill_between(
    X_plot.ravel(),
    y_ard - y_ard_std,
    y_ard + y_ard_std,
    color="navy",
    alpha=0.3,
)
ax.fill_between(
    X_plot.ravel(),
    y_brr - y_brr_std,
    y_brr + y_brr_std,
    color="red",
    alpha=0.3,
)
ax.legend()
_ = ax.set_title("Polynomial fit of a non-linear feature")
plt.show()
```
