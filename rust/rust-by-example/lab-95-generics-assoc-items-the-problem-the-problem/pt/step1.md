# O Problema

Um `trait` genérico quanto ao tipo do contêiner impõe requisitos de especificação de tipos: os usuários do `trait` _devem_ especificar todos os seus tipos genéricos.

No exemplo a seguir, o `Contains` `trait` permite usar os tipos genéricos `A` e `B`. O trait é então implementado para o tipo `Container`, especificando `i32` para `A` e `B`, de modo que possa ser usado com `fn difference()`.

Como `Contains` é genérico, somos obrigados a declarar explicitamente _todos_ os tipos genéricos de `fn difference()`. Na prática, queremos uma forma de expressar que `A` e `B` são determinados pela entrada `C`. Como veremos na próxima seção, os tipos associados oferecem exatamente essa capacidade.

```rust
struct Container(i32, i32);

// A trait which checks if 2 items are stored inside of container.
// Also retrieves first or last value.
trait Contains<A, B> {
    fn contains(&self, _: &A, _: &B) -> bool; // Explicitly requires `A` and `B`.
    fn first(&self) -> i32; // Doesn't explicitly require `A` or `B`.
    fn last(&self) -> i32;  // Doesn't explicitly require `A` or `B`.
}

impl Contains<i32, i32> for Container {
    // True if the numbers stored are equal.
    fn contains(&self, number_1: &i32, number_2: &i32) -> bool {
        (&self.0 == number_1) && (&self.1 == number_2)
    }

    // Grab the first number.
    fn first(&self) -> i32 { self.0 }

    // Grab the last number.
    fn last(&self) -> i32 { self.1 }
}

// `C` contains `A` and `B`. In light of that, having to express `A` and
// `B` again is a nuisance.
fn difference<A, B, C>(container: &C) -> i32 where
    C: Contains<A, B> {
    container.last() - container.first()
}

fn main() {
    let number_1 = 3;
    let number_2 = 10;

    let container = Container(number_1, number_2);

    println!("Does container contain {} and {}: {}",
        &number_1, &number_2,
        container.contains(&number_1, &number_2));
    println!("First number: {}", container.first());
    println!("Last number: {}", container.last());

    println!("The difference is: {}", difference(&container));
}
```
