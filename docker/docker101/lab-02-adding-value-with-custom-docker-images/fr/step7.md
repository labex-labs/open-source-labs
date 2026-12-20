# Étape 7 : Nettoyage

Listez les conteneurs en cours d’exécution et repérez ceux que vous avez démarrés pendant le TP.

```bash
$ docker container ls
```

Remplacez `<container_id>` par l’identifiant de chaque conteneur du TP pour l’arrêter.

```bash
$ docker container stop <container_id>
```

Lisez l’avertissement avant de confirmer. Par défaut, `docker system prune` supprime sur tout l’hôte les conteneurs arrêtés, les réseaux inutilisés, les images orphelines et le cache de construction inutilisé. Les volumes sont conservés. Confirmez uniquement dans l’environnement jetable du TP.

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
