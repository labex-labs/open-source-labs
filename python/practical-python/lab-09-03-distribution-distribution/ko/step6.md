# 연습문제 9.5: 패키지 만들기

이 단계에서는 동료에게 전달한다고 생각하고 패키지를 점검합니다. `porty-app/`의 구성을 앞 단계와 비교하세요. `porty/`를 기준으로 `setup.py`와 `MANIFEST.in`은 어디에 있어야 할까요?

```bash
cd ~/project
ls porty-app
ls porty-app/porty
~/project/porty-env/bin/python -c "from importlib.metadata import version; print(version('porty'))"
```

버전이 `0.0.1`인지 확인하세요. `dist/`에서 공유할 아카이브를 찾으세요. `porty.egg-info`와 같은 빌드 결과물도 있을 수 있습니다.
