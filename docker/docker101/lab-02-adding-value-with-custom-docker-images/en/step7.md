# Step 7: Clean up

List the running containers and identify the ones you started in this lab.

```bash
$ docker container ls
```

Replace `<container_id>` with each lab container’s ID and stop it.

```bash
$ docker container stop <container_id>
```

Review the warning before confirming. By default, `docker system prune` removes stopped containers, unused networks, dangling images and unused build cache across the host. It leaves volumes intact. Only confirm in the disposable lab environment.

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
