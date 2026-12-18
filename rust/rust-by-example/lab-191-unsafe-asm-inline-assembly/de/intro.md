# Einführung

In diesem Lab erkundest du Inline-Assembly in Rust mit dem Makro `asm!`. Du lernst die grundlegende Verwendung, Eingaben und Ausgaben, späte Ausgabeoperanden, explizite Registeroperanden, belegte Register, Symboloperanden und ABI-Clobbers, Registervorlagenmodifizierer, Speicheradressoperanden, Labels und Optionen zur Optimierung des Assemblercodes kennen.

Verwende eine x86-64-Linux-Umgebung mit einem aktuellen stabilen Rust-Compiler. Jedes Beispiel ist ein eigenes, vollständiges Programm. Speichere jeweils einen Codeblock als `main.rs`. Führe `rustc main.rs && ./main` und danach `rustc -O main.rs && ./main` aus, um die beiden Builds zu vergleichen. Eine erfolgreiche Assertion gibt nichts aus. Bei Beispielen mit Ausgabe wird der erwartete Wert im Text genannt.
