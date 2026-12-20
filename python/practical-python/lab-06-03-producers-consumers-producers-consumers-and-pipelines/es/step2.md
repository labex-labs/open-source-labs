# Tubos de Generador

Puedes utilizar este aspecto de los generadores para configurar tuberías de procesamiento (como las tuberías de Unix).

_productor_ → _procesamiento_ → _consumidor_

Las tuberías de procesamiento tienen un productor de datos inicial, un conjunto de etapas de procesamiento intermedio y un consumidor final.

**productor** → _procesamiento_ → _consumidor_

```python
def producer():
    for item in (1, 2, 3):
        yield item
```

El productor puede ser un generador, una lista u otro iterable. Aquí, `yield` envía los números de uno en uno a la siguiente etapa.

_productor_ → _procesamiento_ → **consumidor**

```python
def consumer(s):
    for item in s:
        print(item)
```

El consumidor es un bucle `for`. Recibe los elementos y hace algo con ellos.

_productor_ → **procesamiento** → _consumidor_

```python
def processing(s):
    for item in s:
        yield item * 2
```

Las etapas de procesamiento intermedio consumen y producen elementos al mismo tiempo. Pueden modificar el flujo de datos. También pueden filtrar (descartando elementos).

_productor_ → _procesamiento_ → _consumidor_

```python
def producer():
    for item in (1, 2, 3):
        yield item

def processing(s):
    for item in s:
        yield item * 2

def consumer(s):
    for item in s:
        print(item)
```

Código para configurar la tubería

```python
a = producer()
b = processing(a)
consumer(b)  # Prints 2, 4, and 6 on separate lines
```

Notarás que los datos fluyen incrementalmente a través de las diferentes funciones.

Para este ejercicio, el programa `stocksim.py` debe seguir ejecutándose en segundo plano. Vas a utilizar la función `follow()` que escribiste en el ejercicio anterior.
