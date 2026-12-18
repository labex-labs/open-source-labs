# Построение графиков результатов

На этом шаге сравните кривую проверки при кросс-валидации с потерями OOB, записанными первой моделью. Чем меньше значение log loss, тем лучше. Кривая OOB может колебаться, потому что на каждом этапе для оценки используется другая подвыборка. Пунктирная линия показывает этап, выбранный кросс-валидацией.

```python
import matplotlib.pyplot as plt

stages = np.arange(1, params["n_estimators"] + 1)
plt.figure(figsize=(10, 5))
plt.plot(stages, cv_scores, label="Five-fold CV")
plt.plot(stages, clf.oob_scores_, label="OOB")
plt.axvline(best_n_estimators, color="red", linestyle="--", label="CV choice")
plt.xlabel("Number of iterations")
plt.ylabel("Log loss")
plt.legend()
plt.show()
```
