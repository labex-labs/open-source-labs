# 모든 오류 잡기 (Catching All Errors)

`except Exception`은 `ValueError`를 비롯한 대부분의 애플리케이션 오류를 처리합니다. `KeyboardInterrupt`와 `SystemExit`는 여기에 포함되지 않습니다.

```python
try:
    int("not a number")
except Exception:       # Too broad for a conversion error
    print('An error occurred')
```

일반적으로, 이와 같은 코드를 작성하는 것은 좋지 않은 생각입니다. 왜 실패했는지 알 수 없기 때문입니다.
