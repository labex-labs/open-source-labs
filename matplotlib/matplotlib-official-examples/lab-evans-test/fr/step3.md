# Créer une classe de convertisseur

Dans cette étape, nous allons créer une classe de convertisseur - `FooConverter`. Cette classe définira trois méthodes statiques - `axisinfo`, `convert` et `default_units`.

L’expression `unit == 1.0 or unit == 2.0` compare `unit` à chacune des deux valeurs. Si l’une des comparaisons est vraie, `axisinfo` renvoie un objet `AxisInfo`.

```python
class FooConverter(units.ConversionInterface):
    @staticmethod
    def axisinfo(unit, axis):
        """Return the Foo AxisInfo."""
        if unit == 1.0 or unit == 2.0:
            return units.AxisInfo(
                majloc=ticker.IndexLocator(8, 0),
                majfmt=ticker.FormatStrFormatter("VAL: %s"),
                label='foo',
                )

        else:
            return None

    @staticmethod
    def convert(obj, unit, axis):
        """
        Convert *obj* using *unit*.

        If *obj* is a sequence, return the converted sequence.
        """
        if np.iterable(obj):
            return [o.value(unit) for o in obj]
        else:
            return obj.value(unit)

    @staticmethod
    def default_units(x, axis):
        """Return the default unit for *x* or None."""
        if np.iterable(x):
            for thisx in x:
                return thisx.unit
        else:
            return x.unit
```
