# Passo 7: Limpeza

Liste os contêineres em execução e identifique os que iniciou neste laboratório.

```bash
$ docker container ls
```

Substitua `<container_id>` pelo ID de cada contêiner do laboratório para interrompê-lo.

```bash
$ docker container stop <container_id>
```

Leia o aviso antes de confirmar. Por padrão, `docker system prune` remove de todo o host os contêineres parados, as redes sem uso, as imagens pendentes e o cache de compilação sem uso. Os volumes são preservados. Confirme apenas no ambiente descartável do laboratório.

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
