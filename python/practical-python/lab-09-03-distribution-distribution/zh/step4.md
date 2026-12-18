# 安装你的代码

本步骤将把归档安装到专用虚拟环境中。实验镜像已提供 pip 和构建工具。使用 `--without-pip` 跳过 pip 引导安装，并使用 `--system-site-packages` 让虚拟环境可以看到已安装的系统工具和包。

```bash
cd ~/project/porty-app/dist
python3 -m venv --without-pip --system-site-packages ~/project/porty-env
~/project/porty-env/bin/python -m pip install --no-index --no-build-isolation ./porty-0.0.1.tar.gz
```

安装过程会使用本地归档和现有构建工具。请确认 `porty-0.0.1` 已成功安装。如果找不到归档，请返回构建步骤。
