# Шаг 7. Очистка контейнеров

Выведите список работающих контейнеров и найдите запущенные в этой работе.

```bash
$ docker container ls
```

Подставьте вместо `<container_id>` идентификатор каждого учебного контейнера и остановите его.

```bash
$ docker container stop <container_id>
```

Прочтите предупреждение. По умолчанию `docker system prune` удаляет на всём хосте остановленные контейнеры, неиспользуемые сети, висячие образы и неиспользуемый кэш сборки. Тома сохраняются. Подтверждайте очистку только во временной учебной среде.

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
