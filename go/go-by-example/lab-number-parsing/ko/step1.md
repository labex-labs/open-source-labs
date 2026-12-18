# 숫자 파싱

이 단계에서는 Go 표준 라이브러리의 `strconv` 패키지로 숫자를 파싱합니다. `~/project/number-parsing.go`를 여세요. 시작 파일의 `main` 함수 안에는 `TODO`가 있습니다. 아래 완성 예제로 파일 전체를 바꾸세요.

- 부동 소수점 값에는 `ParseFloat`을 사용합니다. 일반적으로 소수점을 쉼표로 쓰는 언어 환경이어도 입력에는 마침표를 사용합니다.
- 부호 있는 정수에는 `ParseInt`를 사용합니다. 진수를 `0`으로 지정하면 접두사에 따라 진수를 판별합니다. 예를 들어 `0x1c8`은 16진수입니다.
- 부호 없는 정수에는 `ParseUint`를, 10진수 `int`에는 `Atoi`를 사용합니다.
- 결과를 사용하기 전에 오류를 확인합니다. 마지막 호출은 의도적으로 `"wat"`을 `Atoi`에 전달합니다.

```go
package main

import (
    "fmt"
    "strconv"
)

func show(value interface{}, err error) {
    if err != nil {
        fmt.Println(err)
        return
    }
    fmt.Println(value)
}

func main() {
    show(strconv.ParseFloat("1.234", 64))
    show(strconv.ParseInt("123", 0, 64))
    show(strconv.ParseInt("0x1c8", 0, 64))
    show(strconv.ParseUint("789", 0, 64))
    show(strconv.Atoi("135"))
    show(strconv.Atoi("wat"))
}
```

각 변환 함수는 두 값을 반환합니다. 두 값을 그대로 `show`에 전달하면 값과 오류가 이 순서로 제공됩니다. 파일을 저장한 뒤 터미널에서 프로그램을 실행하세요.

```bash
cd ~/project
/usr/local/go/bin/go run number-parsing.go
```

출력된 여섯 줄을 다음과 비교하세요.

```text
1.234
123
456
789
135
strconv.Atoi: parsing "wat": invalid syntax
```

세 번째 줄은 `0x1c8`의 10진수 값입니다. 마지막 줄은 예상된 결과입니다. 첫 줄에 오류가 표시되면 `1.234`에 마침표를 입력했는지, 따옴표를 그대로 유지했는지 확인하세요.
