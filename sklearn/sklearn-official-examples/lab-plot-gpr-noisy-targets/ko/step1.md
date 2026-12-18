# 데이터셋 생성

합성 데이터 세트를 생성합니다. 실제 데이터를 만들어 내는 참 생성 과정은 f(x) = x sin(x)로 정의됩니다.

```python
import numpy as np

X = np.linspace(start=0, stop=10, num=1_000).reshape(-1, 1)
y = np.squeeze(X * np.sin(X))

import matplotlib.pyplot as plt

plt.plot(X, y, label=r"$f(x) = x \sin(x)$", linestyle="dotted")
plt.legend()
plt.xlabel("$x$")
plt.ylabel("$f(x)$")
_ = plt.title("True generative process")
```
