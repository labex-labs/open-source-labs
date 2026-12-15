# Añadir una etiqueta a una línea

Ejecuta el ejemplo en una celda de `line-with-text.ipynb`. Busca la etiqueta roja junto al último punto.

```python
%run line-with-text.py
```

Abre `line-with-text.py` y busca `MyLine`, una subclase de `Line2D`. El método `set_data` mueve el texto al último punto y `draw` dibuja primero la línea y luego el texto. Prueba una línea más corta en otra celda.

```python
line.set_data([0.1, 0.4, 0.7], [0.2, 0.8, 0.3])
assert line.text.get_position() == (0.7, 0.3)
display(fig)
```

La etiqueta debería aparecer justo arriba y a la derecha de (0.7, 0.3). Cambia el último punto y vuelve a ejecutar la celda. ¿Se mueve también la etiqueta?
