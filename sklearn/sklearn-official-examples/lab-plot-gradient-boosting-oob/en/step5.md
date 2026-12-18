# Plot the Results

In this step, you will compare the validation curve with the OOB loss recorded by the first model. Smaller log loss is better. The OOB curve can fluctuate because each stage uses a different subset for evaluation. The dashed line marks the stage selected by cross-validation.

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
