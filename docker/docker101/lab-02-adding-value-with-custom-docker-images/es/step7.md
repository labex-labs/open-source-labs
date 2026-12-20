# Paso 7: Limpiar

Enumera los contenedores en ejecución e identifica los que iniciaste en el laboratorio.

```bash
$ docker container ls
```

Sustituye `<container_id>` por el ID de cada contenedor del laboratorio para detenerlo.

```bash
$ docker container stop <container_id>
```

Lee la advertencia antes de confirmar. De forma predeterminada, `docker system prune` elimina en todo el host los contenedores detenidos, las redes sin usar, las imágenes colgantes y la caché de compilación sin usar. Conserva los volúmenes. Confirma solo en el entorno desechable del laboratorio.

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
