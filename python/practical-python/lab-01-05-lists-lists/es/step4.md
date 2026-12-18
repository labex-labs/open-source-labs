# Eliminación de listas

Puedes eliminar elementos ya sea por valor del elemento o por índice:

```python
# Using the value
names.remove('Curtis')

# Using the index
del names[1]
```

La eliminación de un elemento no crea un hueco. Otros elementos se desplazarán hacia abajo para llenar el espacio vacado. Si hay más de una aparición del elemento, `remove()` eliminará solo la primera aparición.
