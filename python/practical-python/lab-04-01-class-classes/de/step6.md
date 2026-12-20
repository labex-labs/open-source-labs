# Klassenscopierung

Eine Klasse hat einen eigenen Namensraum. Innerhalb einer Methode verweist `move` allein nicht automatisch auf eine andere Methode der Klasse. Mit `self.move` rufst du sie für die aktuelle Instanz auf.

```python
class Player:
    def __init__(self, x, y):
        self.x = x
        self.y = y
        self.health = 100

    def move(self, dx, dy):
        self.x += dx
        self.y += dy

    def left(self, amt):
        # move(-amt, 0) would look for a function outside the class.
        self.move(-amt, 0)
```

Wenn Sie auf einer Instanz operieren möchten, verweisen Sie immer explizit darauf (z.B. `self`).

Ab diesem Satz von Übungen beginnen wir eine Reihe von Änderungen am vorhandenen Code aus vorherigen Abschnitten vorzunehmen. Es ist von entscheidender Bedeutung, dass Sie eine funktionierende Version von Übung 3.18 haben, um zu beginnen. Wenn Sie das nicht haben, arbeiten Sie bitte anhand des Lösungscodes, der sich im Verzeichnis `Solutions/3_18` befindet. Es ist in Ordnung, ihn zu kopieren.
