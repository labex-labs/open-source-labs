# Installing your code

In this step, you will install the archive into a dedicated virtual environment. The lab image already supplies pip and the build tools. Use `--without-pip` to skip bootstrapping pip and `--system-site-packages` to make the installed tools visible. This environment can see system packages.

```bash
cd ~/project/porty-app/dist
python3 -m venv --without-pip --system-site-packages ~/project/porty-env
~/project/porty-env/bin/python -m pip install --no-index --no-build-isolation ./porty-0.0.1.tar.gz
```

The install uses the local archive and existing build tools. Check for a successful installation of `porty-0.0.1`. If the archive is missing, return to the build step.
