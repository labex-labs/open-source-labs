# Commencez

Ouvrez un terminal sur la machine virtuelle LabEx et exécutez `docker -h`, qui vous montrera la page d'aide de l'interface de ligne de commande (CLI) Docker.

```bash
$ docker -h
Flag shorthand -h has been deprecated, please use --help

Usage: docker [OPTIONS] COMMAND

A self-sufficient runtime for containers

...

Management Commands:
builder Manage builds
config Manage Docker configs
container Manage containers
engine Manage the docker engine
image Manage images
network Manage networks
node Manage Swarm nodes
plugin Manage plugins
secret Manage Docker secrets
service Manage services
stack Manage Docker stacks
swarm Manage Swarm
system Manage Docker
trust Manage trust on Docker images
volume Manage volumes
```

La ligne de commande Docker peut être utilisée pour gérer plusieurs fonctionnalités du moteur Docker. Dans ce laboratoire, nous nous concentrerons principalement sur la commande `container`.

Installez `podman` sur votre machine virtuelle LabEx.

```bash
sudo apt-get update
sudo apt-get install podman -y
```

Si `podman` est installé, vous pouvez exécuter la commande alternative pour comparer.

```bash
sudo podman -h
```

Vous pouvez également vérifier la version de votre installation Docker avec `docker version`

```bash
docker version

Client:
Version: 20.10.21
...

Server:
Engine:
Version: 20.10.21
...
```

Vous constatez que Docker installe à la fois un `Client` et un `Server : Docker Engine`. Par exemple, si vous exécutez la même commande pour podman, vous ne verrez que la version de la CLI, car podman s'exécute sans démon et dépend d'un runtime de conteneur conforme à OCI (runc, crun, runv, etc.) pour interfacer avec le système d'exploitation et créer les conteneurs en cours d'exécution.

```bash
sudo podman version --events-backend=none
Version: 3.4.4
API Version: 3.4.4
Go Version: go1.17.3
Built: Thu Jan 1 08:00:00 1970
OS/Arch: linux/amd64
```
