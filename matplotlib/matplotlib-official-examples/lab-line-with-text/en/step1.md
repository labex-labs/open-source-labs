# Attach a Label to a Line

Run the supplied example in a cell of `line-with-text.ipynb`. Look for the red label at the last point.

```python
%run line-with-text.py
```

Open `line-with-text.py` and find `MyLine`, a subclass of `Line2D`. Its `set_data` method moves the text to the last point. Its `draw` method draws the line and then the text. Try a shorter line in a new cell.

```python
line.set_data([0.1, 0.4, 0.7], [0.2, 0.8, 0.3])
assert line.text.get_position() == (0.7, 0.3)
display(fig)
```

The label should now sit just above and to the right of (0.7, 0.3). Change the last point and run the cell again. Does the label follow it?
