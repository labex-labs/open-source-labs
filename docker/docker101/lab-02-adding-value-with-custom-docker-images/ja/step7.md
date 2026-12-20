# 手順 7: クリーンアップ

実行中のコンテナを一覧表示し、この演習で起動したものを確認します。

```bash
$ docker container ls
```

`<container_id>` を各演習用コンテナの ID に置き換えて停止します。

```bash
$ docker container stop <container_id>
```

確認の前に警告を読みます。`docker system prune` はデフォルトでホスト全体の停止中のコンテナ、未使用のネットワーク、宙ぶらりんのイメージ、未使用のビルドキャッシュを削除します。ボリュームは残ります。使い捨ての演習環境でのみ実行を承認してください。

```bash
$ docker system prune
WARNING! This will remove:
- all stopped containers
- all networks not used by at least one container
- all dangling images
- all build cache
Are you sure you want to continue? [y/N] y
Deleted Containers:
0b2ba61df37fb4038d9ae5d145740c63c2c211ae2729fc27dc01b82b5aaafa26

Total reclaimed space: 300.3kB
```
