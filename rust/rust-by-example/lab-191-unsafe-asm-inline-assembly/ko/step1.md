# 인라인 어셈블리

이 단계에서는 `asm!` 매크로를 사용한 작은 프로그램을 실행합니다. 아래 어셈블리와 호출 규약은 x86-64 Linux 전용입니다. 예제를 컴파일하기 전에 `rustc -vV` 출력에서 호스트가 x86-64 Linux인지 확인하세요. 다른 대상에서는 레지스터 이름, 명령어, 호출 규약이 다를 수 있습니다.

인라인 어셈블리를 사용하면 컴파일러가 생성하는 출력에 명령어를 직접 넣을 수 있습니다. 같은 연산을 일반 Rust로 표현할 수 있다면 일반 Rust를 우선하세요. 어셈블리를 사용할 때는 모든 입력, 출력, 레지스터 변경 및 메모리 효과를 정확하게 설명할 책임이 있습니다.

## 기본 사용법

가능한 한 간단한 예제부터 시작해 봅시다.

```rust
fn main() {
    use std::arch::asm;

    unsafe {
        asm!("nop");
    }
}
```

이 코드는 컴파일러가 생성하는 어셈블리에 NOP(아무 작업도 하지 않는) 명령어를 삽입합니다. 임의의 명령어를 삽입해 여러 불변 조건을 깨뜨릴 수 있으므로 모든 `asm!` 호출은 `unsafe` 블록 안에 있어야 합니다. 삽입할 명령어는 `asm!` 매크로의 첫 번째 인수인 문자열 리터럴에 작성합니다.

## 입력과 출력

아무 작업도 하지 않는 명령어를 넣는 것만으로는 재미가 없습니다. 데이터를 실제로 처리해 봅시다.

```rust
fn main() {
    use std::arch::asm;

    let x: u64;
    unsafe {
        asm!("mov {}, 5", out(reg) x);
    }
    assert_eq!(x, 5);
}
```

이 코드는 `u64` 변수 `x`에 값 `5`를 씁니다. 명령어를 지정하는 문자열 리터럴은 실제로 템플릿 문자열이며 Rust 형식 문자열과 같은 규칙을 따릅니다. 다만 템플릿에 넣는 인수는 조금 다르게 지정합니다. 먼저 변수가 인라인 어셈블리의 입력인지 출력인지 지정해야 합니다. 여기서는 `out`을 써서 출력임을 나타냅니다. 어셈블리가 기대하는 레지스터 유형도 지정해야 하므로 `reg`를 사용해 임의의 범용 레지스터를 선택합니다. 컴파일러는 템플릿에서 사용할 적절한 레지스터를 고르고, 어셈블리 실행이 끝난 뒤 그 레지스터에서 변수 값을 읽습니다.

입력도 사용하는 예제를 살펴봅시다.

```rust
fn main() {
    use std::arch::asm;

    let i: u64 = 3;
    let o: u64;
    unsafe {
        asm!(
            "mov {0}, {1}",
            "add {0}, 5",
            out(reg) o,
            in(reg) i,
        );
    }
    assert_eq!(o, 8);
}
```

이 코드는 입력 변수 `i`에 `5`를 더해 결과를 `o`에 씁니다. 어셈블리는 먼저 `i`의 값을 출력 피연산자에 복사한 다음 `5`를 더합니다.

이 예제에서 몇 가지를 확인할 수 있습니다.

첫째, `asm!`에는 여러 템플릿 문자열 인수를 전달할 수 있습니다. 각 인수는 줄바꿈으로 연결한 것처럼 별도의 어셈블리 코드 줄로 취급되므로 코드를 보기 좋게 작성할 수 있습니다.

둘째, 입력은 `out` 대신 `in`으로 선언합니다.

셋째, 다른 형식 문자열과 마찬가지로 인수 번호나 이름을 지정할 수 있습니다. 인라인 어셈블리 템플릿에서는 같은 인수를 여러 번 사용하는 경우가 많아 특히 유용합니다. 복잡한 코드는 이 방식을 사용하면 가독성이 좋아지고 인수 순서를 바꾸지 않고도 명령어 순서를 조정할 수 있습니다.

위 예제를 더 다듬어 `mov` 명령어를 없앨 수도 있습니다.

```rust
fn main() {
    use std::arch::asm;

    let mut x: u64 = 3;
    unsafe {
        asm!("add {0}, 5", inout(reg) x);
    }
    assert_eq!(x, 8);
}
```

`inout`은 입력이면서 출력인 피연산자를 지정합니다. 입력과 출력을 따로 지정하는 것과 달리 두 값이 같은 레지스터에 할당된다는 보장이 있습니다.

`inout` 피연산자의 입력과 출력 부분에 서로 다른 변수를 지정할 수도 있습니다.

```rust
fn main() {
    use std::arch::asm;

    let x: u64 = 3;
    let y: u64;
    unsafe {
        asm!("add {0}, 5", inout(reg) x => y);
    }
    assert_eq!(y, 8);
}
```

## 지연 출력 피연산자

Rust 컴파일러는 피연산자를 보수적으로 할당합니다. `out`은 언제든지 기록될 수 있다고 가정하므로 다른 인수와 위치를 공유할 수 없습니다. 그러나 최적의 성능을 내려면 레지스터를 가능한 한 적게 사용해 인라인 어셈블리 전후에 저장하고 다시 불러오는 작업을 줄이는 것이 중요합니다. Rust는 입력을 모두 사용한 뒤에만 기록되는 출력에 `lateout` 지정자를 제공합니다. `inlateout` 변형도 있습니다.

다음 예제에서는 `inlateout`을 `release` 모드 등 최적화된 경우에 사용할 수 없습니다.

```rust
fn main() {
    use std::arch::asm;

    let mut a: u64 = 4;
    let b: u64 = 4;
    let c: u64 = 4;
    unsafe {
        asm!(
            "add {0}, {1}",
            "add {0}, {2}",
            inout(reg) a,
            in(reg) b,
            in(reg) c,
        );
    }
    assert_eq!(a, 12);
}
```

위 예제는 `inout`을 사용하므로 디버그 빌드와 최적화 빌드 모두에서 올바릅니다. 컴파일러는 같은 입력인 `b`와 `c`에 레지스터 하나를 공유하게 할 수 있지만 `a`에는 별도 레지스터가 필요합니다. 첫 번째 덧셈에서 `a`를 바꾸더라도 두 번째 덧셈은 원래 `c` 값을 사용해야 합니다. 여기서 `a`에 `inlateout`을 쓰면 컴파일러가 `c`와 같은 레지스터를 재사용해 잘못된 결과를 만들 수 있습니다.

반면 모든 입력 레지스터를 읽은 뒤에만 출력을 수정하는 다음 예제에서는 `inlateout`을 사용할 수 있습니다.

```rust
fn main() {
    use std::arch::asm;

    let mut a: u64 = 4;
    let b: u64 = 4;
    unsafe {
        asm!("add {0}, {1}", inlateout(reg) a, in(reg) b);
    }
    assert_eq!(a, 8);
}
```

이 어셈블리 조각은 `a`와 `b`가 같은 레지스터를 할당받아도 올바르게 동작합니다.

## 명시적 레지스터 피연산자

일부 명령어는 고정된 레지스터에 있는 암묵적 피연산자를 사용합니다. 제약을 보여 줄 때 명시적인 레지스터를 선택할 수도 있습니다. 여기서 `bswap`은 `eax`에 있는 32비트 값의 바이트 순서를 뒤집습니다.

```rust
fn main() {
    use std::arch::asm;

    let mut value: u32 = 0x12345678;
    unsafe {
        asm!("bswap eax", inout("eax") value);
    }
    assert_eq!(value, 0x78563412);
}
```

명시적 레지스터 피연산자는 템플릿에 레지스터 이름을 직접 씁니다. `{}` 자리표시자는 없습니다. 위치 피연산자는 이름 지정 피연산자와 명시적 피연산자보다 앞에 와야 합니다. 사용 가능한 레지스터는 대상 플랫폼과 컴파일러 제약에 따라 다릅니다.

x86 `mul` 명령어를 사용하는 다음 예제를 살펴봅시다.

```rust
fn main() {
    use std::arch::asm;

    fn mul(a: u64, b: u64) -> u128 {
        let lo: u64;
        let hi: u64;

        unsafe {
            asm!(
                // The x86 mul instruction takes rax as an implicit input and writes
                // the 128-bit result of the multiplication to rdx:rax (high:low).
                "mul {}",
                in(reg) a,
                inlateout("rax") b => lo,
                lateout("rdx") hi
            );
        }

        ((hi as u128) << 64) + lo as u128
    }
    assert_eq!(mul(u64::MAX, 2), u128::from(u64::MAX) * 2);
}
```

이 예제는 `mul` 명령어로 64비트 입력 두 개를 곱해 128비트 결과를 만듭니다. 유일한 명시적 피연산자는 `a`의 값으로 채우는 레지스터입니다. 두 번째 피연산자는 암묵적으로 `rax`를 사용하며 `b`의 값이 들어갑니다. 결과의 하위 64비트는 `rax`에 저장되어 `lo`에 전달되고, 상위 64비트는 `rdx`에 저장되어 `hi`에 전달됩니다.

## 덮어쓴 레지스터

인라인 어셈블리는 출력으로 필요하지 않은 상태를 바꾸는 경우가 많습니다. 어셈블리에서 임시 레지스터를 사용하거나 명령어가 더 이상 확인하지 않을 상태를 수정하기 때문입니다. 이렇게 바뀐 상태를 보통 클로버(clobber)라고 합니다. 컴파일러가 인라인 어셈블리 전후에 해당 상태를 저장하고 복원해야 할 수 있으므로 이를 컴파일러에 알려야 합니다.

```rust
use std::arch::asm;

fn main() {
    // three entries of four bytes each
    let mut name_buf = [0_u8; 12];
    // String is stored as ascii in ebx, edx, ecx in order
    // Because ebx is reserved, the asm needs to preserve the value of it.
    // So we push and pop it around the main asm.
    // 64 bit mode on 64 bit processors does not allow pushing/popping of
    // 32 bit registers (like ebx), so we have to use the extended rbx register instead.

    unsafe {
        asm!(
            "push rbx",
            "cpuid",
            "mov [rdi], ebx",
            "mov [rdi + 4], edx",
            "mov [rdi + 8], ecx",
            "pop rbx",
            // We use a pointer to an array for storing the values to simplify
            // the Rust code at the cost of a couple more asm instructions
            // This is more explicit with how the asm works however, as opposed
            // to explicit register outputs such as `out("ecx") val`
            // The *pointer itself* is only an input even though it's written behind
            in("rdi") name_buf.as_mut_ptr(),
            // select cpuid 0, also specify eax as clobbered
            inout("eax") 0 => _,
            // cpuid clobbers these registers too
            out("ecx") _,
            out("edx") _,
        );
    }

    let name = core::str::from_utf8(&name_buf).unwrap();
    println!("CPU Manufacturer ID: {}", name);
}
```

위 예제에서는 `cpuid` 명령어로 CPU 제조업체 ID를 읽습니다. 이 명령어는 `eax`에 지원되는 최대 `cpuid` 인수를 쓰고, `ebx`, `edx`, `ecx`에는 제조업체 ID의 ASCII 바이트를 순서대로 씁니다.

`eax`를 읽지 않더라도 이 레지스터가 수정되었음을 알려야 컴파일러가 asm 실행 전에 레지스터에 있던 값을 보존할 수 있습니다. 변수 이름 대신 `_`을 출력 피연산자로 선언하면 출력값을 버린다는 뜻이 됩니다.

이 코드는 LLVM에서 `ebx`가 예약 레지스터인 제약도 처리합니다. LLVM은 이 레지스터를 전적으로 관리한다고 가정하므로 asm 블록을 끝내기 전에 원래 값으로 복원해야 합니다. 따라서 일반 레지스터 클래스(예: `in(reg)`) 할당에 사용되는 경우를 제외하면 입력이나 출력으로 사용할 수 없습니다. 예약 레지스터에서 `reg` 피연산자를 사용하면 컴파일러가 같은 레지스터를 공유해 입력이나 출력을 알아차리지 못한 채 손상시킬 위험이 있습니다.

이를 피하려고 `rdi`에 출력 배열 포인터를 저장하고 `push`로 `ebx`를 보존합니다. asm 블록 안에서 `ebx` 값을 배열에 읽어 넣은 뒤 `pop`으로 `ebx`의 원래 값을 복구합니다. 레지스터 전체를 보존하기 위해 `push`와 `pop`에는 64비트 `rbx` 이름을 사용합니다. 32비트 대상에서는 `push`/`pop`에 `ebx`를 사용합니다.

일반 레지스터 클래스를 사용해 asm 코드에서 임시 레지스터를 얻는 방법으로도 활용할 수 있습니다.

```rust
fn main() {
    use std::arch::asm;

    // Multiply x by 6 using shifts and adds
    let mut x: u64 = 4;
    unsafe {
        asm!(
            "mov {tmp}, {x}",
            "shl {tmp}, 1",
            "shl {x}, 2",
            "add {x}, {tmp}",
            x = inout(reg) x,
            tmp = out(reg) _,
        );
    }
    assert_eq!(x, 4 * 6);
}
```

## 심볼 피연산자와 ABI 클로버

기본적으로 `asm!`은 출력으로 지정하지 않은 모든 레지스터의 내용은 어셈블리 코드가 보존한다고 가정합니다. `asm!`의 `clobber_abi` 인수는 지정한 호출 규약 ABI에 맞는 클로버 피연산자를 자동으로 넣도록 컴파일러에 알립니다. 해당 ABI에서 완전히 보존되지 않는 레지스터는 클로버된 것으로 처리됩니다. `clobber_abi` 인수를 여러 개 지정하면 각 ABI의 클로버가 모두 추가됩니다.

```rust
fn main() {
    use std::arch::asm;

    extern "C" fn foo(arg: i32) -> i32 {
        println!("arg = {}", arg);
        arg.wrapping_mul(2)
    }

    fn call_foo(arg: i32) -> i32 {
        unsafe {
            let result;
            asm!(
                "call {}",
                // Function pointer to call
                in(reg) foo as extern "C" fn(i32) -> i32,
                // 1st argument in rdi
                in("rdi") arg,
                // Return value in rax
                out("rax") result,
                // Mark all registers which are not preserved by the "C" calling
                // convention as clobbered.
                clobber_abi("C"),
            );
            result
        }
    }
    assert_eq!(call_foo(21), 42);
}
```

x86-64 Linux에서는 인수가 `rdi`를 통해 전달되고 반환값은 `rax`에서 읽습니다. `arg = 21`, 반환값은 `42`가 예상됩니다. 다른 플랫폼은 다른 인수 레지스터를 사용할 수 있습니다.

## 레지스터 템플릿 수정자

레지스터 이름을 템플릿 문자열에 넣는 방식을 세밀하게 제어해야 할 때가 있습니다. 한 레지스터의 일부를 가리키는 이름이 여러 개인 아키텍처에서 필요합니다. 예를 들어 64비트 레지스터의 하위 32비트를 가리킬 수 있습니다.

기본적으로 컴파일러는 전체 레지스터 크기를 가리키는 이름을 선택합니다. 예를 들어 x86-64에서는 `rax`, x86에서는 `eax`입니다.

형식 문자열과 마찬가지로 템플릿 문자열 피연산자에 수정자를 지정해 기본 동작을 바꿀 수 있습니다.

```rust
fn main() {
    use std::arch::asm;

    let mut x: u16 = 0xab;

    unsafe {
        asm!("mov {0:h}, {0:l}", inout(reg_abcd) x);
    }

    assert_eq!(x, 0xabab);
}
```

이 예제는 `reg_abcd` 레지스터 클래스를 사용해 할당 범위를 레거시 x86 레지스터 네 개(`ax`, `bx`, `cx`, `dx`)로 제한합니다. 이 레지스터는 처음 두 바이트를 각각 따로 지정할 수 있습니다.

레지스터 할당기가 `x`를 `ax`에 할당했다고 가정해 봅시다. `h` 수정자는 해당 레지스터의 상위 바이트 이름을, `l` 수정자는 하위 바이트 이름을 출력합니다. 따라서 asm 코드는 `mov ah, al`로 확장되어 값의 하위 바이트를 상위 바이트로 복사합니다.

작은 데이터 유형(예: `u16`)을 피연산자로 사용하면서 템플릿 수정자를 생략하면 컴파일러가 경고를 내고 올바른 수정자를 제안합니다.

## 메모리 주소 피연산자

일부 어셈블리 명령어는 메모리 주소나 메모리 위치를 통해 전달되는 피연산자가 필요합니다. 대상 아키텍처에서 지정한 메모리 주소 구문을 직접 사용해야 합니다. 예를 들어 x86/x86_64에서 Intel 어셈블리 구문을 사용하면 메모리 피연산자임을 나타내기 위해 입력이나 출력을 `[]`로 감쌉니다.

```rust
fn main() {
    use std::arch::asm;

    let value: u64 = 37;
    let copy: u64;
    unsafe {
        asm!(
            "mov {result}, [{address}]",
            address = in(reg) &value,
            result = out(reg) copy,
            options(readonly, nostack),
        );
    }
    assert_eq!(copy, 37);
}
```

이 주소는 읽기 작업이 끝날 때까지 유효한 `u64`를 가리킵니다. 대괄호는 해당 메모리의 값을 읽습니다. 이 예제는 메모리를 읽으므로 `nomem` 옵션을 지정하면 안 됩니다.

## 레이블

지역 레이블을 포함해 이름이 있는 레이블을 재사용하면 어셈블러나 링커 오류 또는 예기치 않은 동작이 발생할 수 있습니다. 재사용은 여러 방식으로 생길 수 있습니다.

- 명시적 재사용: 하나의 `asm!` 블록 안이나 여러 블록에서 같은 레이블을 사용합니다.
- 인라인으로 인한 암묵적 재사용: 컴파일러가 함수를 여러 곳에 인라인하면서 `asm!` 블록의 복사본을 만들 수 있습니다.
- LTO로 인한 암묵적 재사용: LTO가 다른 크레이트의 코드를 같은 코드 생성 단위에 넣어 임의의 레이블을 가져올 수 있습니다.

따라서 인라인 어셈블리에서는 GNU 어셈블러의 **숫자 지역 레이블**만 사용해야 합니다. 어셈블리 코드에서 심볼을 정의하면 중복 심볼 때문에 어셈블러 및/또는 링커 오류가 발생할 수 있습니다.

또한 x86에서 기본 Intel 구문을 쓸 때 `0`, `11`, `101010`처럼 `0`과 `1`만으로 된 레이블은 이진 리터럴로 잘못 해석될 수 있으므로 피하세요. `options(att_syntax)`를 사용하면 모호성을 없앨 수 있지만 해당 `asm!` 블록 전체의 구문이 바뀝니다. `options`에 관한 설명은 마지막 절을 참조하세요.

```rust
fn main() {
    use std::arch::asm;

    let a: u64;
    unsafe {
        asm!(
            "mov {0}, 10",
            "2:",
            "sub {0}, 1",
            "cmp {0}, 3",
            "jle 2f",
            "jmp 2b",
            "2:",
            "add {0}, 2",
            out(reg) a
        );
    }
    assert_eq!(a, 5);
}
```

이 코드는 `{0}` 레지스터 값을 10에서 3으로 줄인 다음 2를 더해 `a`에 저장합니다.

이 예제에서는 다음을 확인할 수 있습니다.

- 같은 숫자를 하나의 인라인 블록에서 여러 번 레이블로 사용할 수 있습니다.
- 숫자 레이블을 명령어 피연산자처럼 참조할 때는 뒤에 `b`(뒤쪽) 또는 `f`(앞쪽)를 붙여야 합니다. 그러면 해당 방향에서 가장 가까운 같은 숫자의 레이블을 가리킵니다.

## 옵션

기본적으로 인라인 어셈블리 블록은 사용자 지정 호출 규약을 사용하는 외부 FFI 함수 호출처럼 취급됩니다. 메모리를 읽고 쓸 수 있으며 관찰 가능한 부작용이 있을 수 있습니다. 많은 경우 어셈블리가 실제로 수행하는 작업을 컴파일러에 더 자세히 알려 최적화할 수 있습니다.

앞서 사용한 `add` 명령어 예제를 다시 살펴봅시다.

```rust
fn main() {
    use std::arch::asm;

    let mut a: u64 = 4;
    let b: u64 = 4;
    unsafe {
        asm!(
            "add {0}, {1}",
            inlateout(reg) a, in(reg) b,
            options(pure, nomem, nostack),
        );
    }
    assert_eq!(a, 8);
}
```

옵션은 `asm!` 매크로의 선택적 마지막 인수로 전달합니다. 여기서는 세 가지 옵션을 지정했습니다.

- `pure`는 asm 코드에 관찰 가능한 부작용이 없고 출력이 입력에만 의존한다는 뜻입니다. 컴파일러 최적화기가 asm을 덜 실행하거나 완전히 제거할 수 있습니다.
- `nomem`은 asm 코드가 메모리를 읽거나 쓰지 않는다는 뜻입니다. 기본적으로 컴파일러는 피연산자로 전달한 포인터나 전역 변수 등을 통해 접근할 수 있는 메모리 주소를 인라인 어셈블리가 읽거나 쓸 수 있다고 가정합니다.
- `nostack`은 asm 코드가 스택에 데이터를 푸시하지 않는다는 뜻입니다. x86-64 스택 레드 존 같은 최적화를 사용해 스택 포인터 조정을 피할 수 있습니다.

이 옵션을 지정하면 `asm!`을 사용하는 코드를 컴파일러가 더 잘 최적화할 수 있습니다. 예를 들어 사용되지 않는 출력을 가진 순수 `asm!` 블록을 제거할 수 있습니다.

사용 가능한 옵션과 효과의 전체 목록은 [Rust 참조 문서](https://doc.rust-lang.org/stable/reference/inline-assembly.html)를 확인하세요.
