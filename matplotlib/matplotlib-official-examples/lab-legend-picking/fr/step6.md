# Définir la fonction d'événement On Pick

Nous allons définir la fonction d'événement de sélection qui bascule la visibilité de la ligne d'origine correspondant à la ligne de proxy de la légende.

Dans `on_pick`, l’expression `1.0 if visible else 0.2` rend le trait de la légende opaque quand la courbe est visible et l’estompe quand la courbe est masquée.

```python
def on_pick(event):
    # On the pick event, find the original line corresponding to the legend
    # proxy line, and toggle its visibility.
    legline = event.artist
    origline = lined[legline]
    visible = not origline.get_visible()
    origline.set_visible(visible)
    # Change the alpha on the line in the legend, so we can see what lines
    # have been toggled.
    legline.set_alpha(1.0 if visible else 0.2)
    fig.canvas.draw()
```
