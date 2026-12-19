# Créer la figure et le GridSpec externe

L'étape suivante est de créer une figure et un gridspec externe. Dans cet exemple, nous allons créer un gridspec 1 x 2.

```python
fig = plt.figure()
gs0 = gridspec.GridSpec(1, 2, figure=fig)
```
