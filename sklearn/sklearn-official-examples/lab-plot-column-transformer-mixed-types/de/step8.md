# Leistung der Pipeline bewerten

In diesem Schritt bewerten wir die Leistung der Pipeline, indem wir den Modellscore berechnen.

```python
print("model score: %.3f" % clf.score(X_test, y_test))
```
