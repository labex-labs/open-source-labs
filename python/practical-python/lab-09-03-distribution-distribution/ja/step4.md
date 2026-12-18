# 自分のコードをインストールする

この手順では、専用の仮想環境にアーカイブをインストールします。Lab イメージには pip とビルドツールがすでに用意されています。pip の初期セットアップを省略するには `--without-pip` を、インストール済みのツールを利用できるようにするには `--system-site-packages` を指定します。この仮想環境からシステムパッケージを参照できます。

```bash
cd ~/project/porty-app/dist
python3 -m venv --without-pip --system-site-packages ~/project/porty-env
~/project/porty-env/bin/python -m pip install --no-index --no-build-isolation ./porty-0.0.1.tar.gz
```

インストールにはローカルのアーカイブと既存のビルドツールが使われます。`porty-0.0.1` のインストールが成功したことを確認してください。アーカイブが見つからない場合は、ビルドの手順に戻ります。
