# 练习 9.5：制作一个软件包

本步骤将像准备交给同事一样检查软件包。按照前面步骤核对 `porty-app/` 的目录布局。`setup.py` 和 `MANIFEST.in` 应该放在 `porty/` 的什么位置？

```bash
cd ~/project
ls porty-app
ls porty-app/porty
~/project/porty-env/bin/python -c "from importlib.metadata import version; print(version('porty'))"
```

预期版本为 `0.0.1`。请指出 `dist/` 中要分享的归档文件。目录中也可能出现 `porty.egg-info` 等构建产物。
