# 다항식 예측과 불확실성 그래프

이 단계에서는 각 평균 예측값의 위아래로 예측 표준편차 1만큼의 범위를 음영으로 표시합니다. 두 곡선을 실제 함수와 비교하고, 특히 가장 큰 학습 입력값을 넘어선 구간을 살펴보세요. 관측 범위 안에서 잘 맞더라도 외삽 결과는 좋지 않을 수 있습니다.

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
