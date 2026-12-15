# Ajouter une étiquette à une ligne

Exécutez cet exemple dans une cellule de `line-with-text.ipynb`. Repérez l’étiquette rouge près du dernier point.

```python
%run line-with-text.py
```

Ouvrez `line-with-text.py` et cherchez `MyLine`, une sous-classe de `Line2D`. La méthode `set_data` place le texte au dernier point et `draw` trace la ligne avant de dessiner le texte. Essayez une ligne plus courte dans une nouvelle cellule.

```python
line.set_data([0.1, 0.4, 0.7], [0.2, 0.8, 0.3])
assert line.text.get_position() == (0.7, 0.3)
display(fig)
```

L’étiquette devrait se trouver juste au-dessus et à droite de (0.7, 0.3). Modifiez le dernier point et relancez la cellule. L’étiquette se déplace-t-elle aussi ?
