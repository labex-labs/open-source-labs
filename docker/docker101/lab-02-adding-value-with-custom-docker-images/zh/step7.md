# 步骤 7：清理

列出正在运行的容器，找出本实验启动的容器。

```bash
$ docker container ls
```

将 `<container_id>` 替换为各实验容器的 ID，逐一停止它们。

```bash
$ docker container stop <container_id>
```

确认前先阅读警告。默认情况下，`docker system prune` 会清理整台主机上已停止的容器、未使用的网络、悬空镜像和未使用的构建缓存，保留数据卷。仅在可丢弃的实验环境中确认。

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
