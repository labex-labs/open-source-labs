# MANIFEST.in 만들기

이 단계에서는 소스 아카이브에 CSV 파일 두 개를 포함합니다. `~/project/porty-app`에서 `setup.py`와 같은 위치에 `MANIFEST.in`을 만들고 다음 줄을 저장하세요.

```text
include *.csv
```

이 패턴은 프로젝트 루트에 있는 CSV 파일을 소스 배포판에 포함합니다. CSV 파일을 가져올 수 있는 Python 모듈로 설치하는 것은 아닙니다.
