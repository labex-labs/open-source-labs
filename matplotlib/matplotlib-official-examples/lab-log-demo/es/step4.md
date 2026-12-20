# Gráfico con Barras de Error

Cada punto tiene barras de error horizontales y verticales. En el eje y logarítmico, `ax4.set_ylim(bottom=0.1)` fija el límite inferior visible. La parte de la barra que queda por debajo se oculta sin modificar los datos.

```python
import matplotlib.pyplot as plt
import numpy as np

# Data for plotting
x = 10.0**np.linspace(0.0, 2.0, 20)
y = x**2.0

# Create figure
fig, ax4 = plt.subplots()

# Set x-axis and y-axis to logarithmic scale
ax4.set_xscale("log", nonpositive='clip')
ax4.set_yscale("log", nonpositive='clip')

# Plot data with error bars
ax4.errorbar(x, y, xerr=0.1 * x, yerr=5.0 + 0.75 * y)

# Set title and y-axis limit
ax4.set(title='Gráfico de barras de error')
ax4.set_ylim(bottom=0.1)

# Display plot
plt.show()
```
