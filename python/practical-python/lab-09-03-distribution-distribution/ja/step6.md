# 演習 9.5: パッケージを作成する

この手順では、同僚に渡すつもりでパッケージの構成を確認します。`porty-app/` の配置を前の手順と照らし合わせてください。`setup.py` と `MANIFEST.in` は `porty/` に対してどこに置くべきでしょうか。

```bash
cd ~/project
ls porty-app
ls porty-app/porty
~/project/porty-env/bin/python -c "from importlib.metadata import version; print(version('porty'))"
```

バージョン `0.0.1` が表示されることを確認します。共有するアーカイブは `dist/` 内にあります。`porty.egg-info` などのビルド出力も存在する場合があります。
