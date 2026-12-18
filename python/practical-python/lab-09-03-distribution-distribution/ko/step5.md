# 설명

이 단계에서는 소스 트리 바깥에서 설치된 사본을 확인합니다. 소스 트리 안에서 확인하면 Python이 로컬 폴더를 먼저 찾을 수 있습니다.

```bash
cd ~/project
~/project/porty-env/bin/python -c "import porty.stock; print(porty.stock.__file__)"
```

`porty-env` 아래에 있고 `porty/stock.py`로 끝나는 경로를 찾으세요. 이 예제는 순수 Python만 사용합니다. 추가 의존성이나 컴파일 확장에는 다른 빌드 도구가 필요할 수 있습니다.
