# Exercise 9.5: Make a package

In this step, you will review your package as if handing it to a colleague. Check the layout of `porty-app/` against the earlier steps. Where should `setup.py` and `MANIFEST.in` be relative to `porty/`?

```bash
cd ~/project
ls porty-app
ls porty-app/porty
~/project/porty-env/bin/python -c "from importlib.metadata import version; print(version('porty'))"
```

Expect version `0.0.1`. Identify the archive to share in `dist/`. Build outputs such as `porty.egg-info` may also be present.
