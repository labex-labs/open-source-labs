# Die On-Pick-Ereignisfunktion definieren

Wir werden die Funktion für das Auslöseereignis beim Auswählen definieren, die die Sichtbarkeit der ursprünglichen Linie entsprechend der Legendenproxy-Linie umschaltet.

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
