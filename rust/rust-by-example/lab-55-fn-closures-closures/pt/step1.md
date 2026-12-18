# Fechamentos

Fechamentos são funções que podem capturar o ambiente ao redor. Por exemplo, um fechamento que captura a variável `x`:

```rust
|val| val + x
```

A sintaxe e os recursos dos fechamentos os tornam muito convenientes para uso pontual. Chamar um fechamento é igual a chamar uma função. No entanto, tanto os tipos de entrada quanto o tipo de retorno _podem_ ser inferidos, enquanto os nomes das variáveis de entrada _devem_ ser especificados.

Outras características dos fechamentos incluem:

- usar `||` em vez de `()` para delimitar as variáveis de entrada;
- usar opcionalmente `{}` para delimitar o corpo quando há uma única expressão (caso contrário, as chaves são obrigatórias);
- poder capturar variáveis do ambiente externo.

```rust
fn main() {
    let outer_var = 42;

    // A regular function can't refer to variables in the enclosing environment
    //fn function(i: i32) -> i32 { i + outer_var }
    // TODO: uncomment the line above and see the compiler error. The compiler
    // suggests that we define a closure instead.

    // Closures are anonymous, here we are binding them to references
    // Annotation is identical to function annotation but is optional
    // as are the `{}` wrapping the body. These nameless functions
    // are assigned to appropriately named variables.
    let closure_annotated = |i: i32| -> i32 { i + outer_var };
    let closure_inferred  = |i     |          i + outer_var  ;

    // Call the closures.
    println!("closure_annotated: {}", closure_annotated(1));
    println!("closure_inferred: {}", closure_inferred(1));
    // Once closure's type has been inferred, it cannot be inferred again with another type.
    //println!("cannot reuse closure_inferred with another type: {}", closure_inferred(42i64));
    // TODO: uncomment the line above and see the compiler error.

    // A closure taking no arguments which returns an `i32`.
    // The return type is inferred.
    let one = || 1;
    println!("closure returning one: {}", one());

}
```
