# Schritt 7: Bereinigen

Listen Sie die laufenden Container auf und ermitteln Sie die in dieser Übung gestarteten Container.

```bash
$ docker container ls
```

Ersetzen Sie `<container_id>` jeweils durch die ID eines Übungscontainers, um ihn zu stoppen.

```bash
$ docker container stop <container_id>
```

Lesen Sie vor dem Bestätigen die Warnung. Standardmäßig entfernt `docker system prune` auf dem gesamten Host gestoppte Container, ungenutzte Netzwerke, verwaiste Images und ungenutzten Build-Cache. Volumes bleiben erhalten. Bestätigen Sie nur in der temporären Übungsumgebung.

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
