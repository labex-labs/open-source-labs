# Créer le premier objet de texte

La première étape consiste à créer le premier objet de texte à l'aide de `~.Axes.text`. Cet objet de texte sera le point de départ du processus de concaténation. Le code suivant crée un objet de texte rouge avec le mot "Matplotlib" à la position (0,1, 0,5) sur le graphique.

```python
text = ax.text(.1, .5, "Matplotlib", color="red")
```
