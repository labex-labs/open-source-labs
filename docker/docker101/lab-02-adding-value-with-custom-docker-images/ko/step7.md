# 7단계: 정리

실행 중인 컨테이너 목록에서 이 실습에서 시작한 컨테이너를 확인하세요.

```bash
$ docker container ls
```

`<container_id>`를 각 실습 컨테이너의 ID로 바꿔 컨테이너를 중지하세요.

```bash
$ docker container stop <container_id>
```

확인하기 전에 경고를 읽으세요. 기본적으로 `docker system prune`은 호스트 전체에서 중지된 컨테이너, 사용하지 않는 네트워크, 댕글링 이미지 및 사용하지 않는 빌드 캐시를 삭제합니다. 볼륨은 유지됩니다. 폐기 가능한 실습 환경에서만 승인하세요.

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
