# Упражнение 9.5: Создание пакета

На этом шаге проверьте пакет так, как если бы вы передавали его коллеге. Сопоставьте структуру `porty-app/` с предыдущими шагами. Где относительно каталога `porty/` должны находиться `setup.py` и `MANIFEST.in`?

```bash
cd ~/project
ls porty-app
ls porty-app/porty
~/project/porty-env/bin/python -c "from importlib.metadata import version; print(version('porty'))"
```

Ожидаемая версия — `0.0.1`. Найдите архив для передачи в `dist/`. Там также могут находиться результаты сборки, например `porty.egg-info`.
