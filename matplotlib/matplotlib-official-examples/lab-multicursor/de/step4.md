# MultiCursor hinzufügen

Schließlich werden wir die `MultiCursor`-Funktion hinzufügen, um einen Cursor auf allen drei Diagrammen anzuzeigen, wenn über einem Datenpunkt gehovered wird.

```python
multi = MultiCursor(None, (ax1, ax2, ax3), color='r', lw=1)
plt.show()
```
