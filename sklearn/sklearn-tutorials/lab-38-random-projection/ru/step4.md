# Разреженная случайная проекция

Теперь попробуем другой тип случайной проекции — разреженную случайную проекцию.

```python
transformer = random_projection.SparseRandomProjection()
X_new = transformer.fit_transform(X)
```

Здесь мы создали экземпляр класса `SparseRandomProjection` и применили его к данным `X` с помощью метода `fit_transform`. Результат сохранён в переменной `X_new`.
