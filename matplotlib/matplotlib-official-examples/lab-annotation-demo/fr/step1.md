# Spécification des points de texte et des points d'annotation

Vous devez spécifier un point d'annotation `xy=(x, y)` pour annoter ce point. De plus, vous pouvez spécifier un point de texte `xytext=(x, y)` pour la position du texte de cette annotation. Facultativement, vous pouvez spécifier le système de coordonnées de `xy` et `xytext` avec l'une des chaînes suivantes pour `xycoords` et `textcoords` (valeur par défaut : 'data') :

- 'points de figure' : points à partir du coin inférieur gauche de la figure
- 'pixels de figure' : pixels à partir du coin inférieur gauche de la figure
- 'fraction de figure' : (0, 0) est le coin inférieur gauche de la figure et (1, 1) est le coin supérieur droit
- 'points d'axes' : points à partir du coin inférieur gauche des axes
- 'pixels d'axes' : pixels à partir du coin inférieur gauche des axes
- 'fraction d'axes' : (0, 0) est le coin inférieur gauche des axes et (1, 1) est le coin supérieur droit
- 'points d'offset' : Spécifiez un décalage (en points) à partir de la valeur xy
- 'pixels d'offset' : Spécifiez un décalage (en pixels) à partir de la valeur xy
- 'data' : utiliser le système de coordonnées de données des axes

Remarque : pour les systèmes de coordonnées physiques (points ou pixels), l'origine est le (bas, gauche) de la figure ou des axes.

Facultativement, vous pouvez spécifier les propriétés de la flèche qui trace une flèche du texte au point annoté en donnant un dictionnaire de propriétés de flèche. Les clés valides sont :

- `width` : la largeur de la flèche en points
- `frac` : la fraction de la longueur de la flèche occupée par la tête
- `headwidth` : la largeur de la base de la tête de flèche en points
- `shrink` : déplacer l'extrémité et la base d'un certain pourcentage loin du point annoté et du texte
- `n'importe quelle clé pour matplotlib.patches.polygon` (par exemple, facecolor)

```python
import matplotlib.pyplot as plt
import numpy as np

from matplotlib.patches import Ellipse
from matplotlib.text import OffsetFrom

# Create our figure and data we'll use for plotting
fig, ax = plt.subplots(figsize=(4, 4))

t = np.arange(0.0, 5.0, 0.01)
s = np.cos(2*np.pi*t)

# Plot a line and add some simple annotations
line, = ax.plot(t, s)
ax.annotate('figure pixels',
            xy=(10, 10), xycoords='figure pixels')
ax.annotate('figure points',
            xy=(107, 110), xycoords='figure points',
            fontsize=12)
ax.annotate('figure fraction',
            xy=(.025, .975), xycoords='figure fraction',
            horizontalalignment='left', verticalalignment='top',
            fontsize=20)

# The following examples show off how these arrows are drawn.

ax.annotate('point offset from data',
            xy=(3, 1), xycoords='data',
            xytext=(-10, 90), textcoords='offset points',
            arrowprops=dict(facecolor='black', shrink=0.05),
            horizontalalignment='center', verticalalignment='bottom')

ax.annotate('axes fraction',
            xy=(2, 1), xycoords='data',
            xytext=(0.36, 0.68), textcoords='axes fraction',
            arrowprops=dict(facecolor='black', shrink=0.05),
            horizontalalignment='right', verticalalignment='top')

# You may also use negative points or pixels to specify from (right, top).
# E.g., (-10, 10) is 10 points to the left of the right side of the axes and 10
# points above the bottom

ax.annotate('pixel offset from axes fraction',
            xy=(1, 0), xycoords='axes fraction',
            xytext=(-20, 20), textcoords='offset pixels',
            horizontalalignment='right',
            verticalalignment='bottom')

ax.set(xlim=(-1, 5), ylim=(-3, 5))
```
