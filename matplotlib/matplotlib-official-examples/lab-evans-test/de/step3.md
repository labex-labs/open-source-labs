# Erstellen Sie eine Konverterklasse

In diesem Schritt werden wir eine Konverterklasse - `FooConverter` - erstellen. Diese Klasse wird drei statische Methoden definieren - `axisinfo`, `convert` und `default_units`.

Die Bedingung `unit == 1.0 or unit == 2.0` prüft die beiden Einheiten einzeln. Trifft einer der Vergleiche zu, gibt `axisinfo` ein `AxisInfo`-Objekt zurück.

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
