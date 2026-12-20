# Alcance de clase

Una clase tiene su propio espacio de nombres. Dentro de un método, el nombre `move` por sí solo no hace referencia automática a otro método de la clase. Usa `self.move` para llamarlo en la instancia actual.

```python
class Player:
    def __init__(self, x, y):
        self.x = x
        self.y = y
        self.health = 100

    def move(self, dx, dy):
        self.x += dx
        self.y += dy

    def left(self, amt):
        # move(-amt, 0) would look for a function outside the class.
        self.move(-amt, 0)
```

Si quieres operar sobre una instancia, siempre la referenciar explícitamente (por ejemplo, `self`).

A partir de este conjunto de ejercicios, comenzamos a realizar una serie de cambios en el código existente de secciones anteriores. Es fundamental que tengas una versión funcional del Ejercicio 3.18 para comenzar. Si no la tienes, por favor trabaja a partir del código de solución que se encuentra en el directorio `Solutions/3_18`. Está bien copiarlo.
