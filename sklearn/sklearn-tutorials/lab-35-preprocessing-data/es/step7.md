# Creación de Transformadores Personalizados

En algunos casos, puede que queramos convertir una función de Python existente en un transformador para ayudar en la limpieza o procesamiento de datos. Podemos lograr esto utilizando el `FunctionTransformer` de scikit-learn.

```python
from sklearn.preprocessing import FunctionTransformer
import numpy as np

# Crea una función personalizada
def custom_function(X):
    return np.log1p(X)

# Inicializa el FunctionTransformer
transformer = FunctionTransformer(custom_function)

# Crea un conjunto de datos de muestra
X = np.array([[0, 1],
              [2, 3]])

# Transforma los datos utilizando la función personalizada
X_transformed = transformer.transform(X)

# Imprime los datos transformados
print
```

**Nota sobre la salida.** En Python 3, la última línea, `print`, solo hace referencia a la función y no la llama. La transformación guarda el resultado en `X_transformed`, pero esa línea no muestra el contenido de la matriz.
