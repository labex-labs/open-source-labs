# Suppression d'éléments dans une liste

Vous pouvez supprimer un élément par sa valeur ou par son index :

```python
# Using the value
names.remove('Curtis')

# Using the index
del names[1]
```

La suppression ne crée pas de trou : les autres éléments se décalent pour occuper la place libérée. Si la valeur apparaît plusieurs fois, `remove()` ne supprime que sa première occurrence.
