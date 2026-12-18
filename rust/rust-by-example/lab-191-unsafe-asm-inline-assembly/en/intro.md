# Introduction

In this lab, we will explore the usage of inline assembly in Rust using the `asm!` macro. We will cover the basic usage of inline assembly, inputs and outputs, late output operands, explicit register operands, clobbered registers, symbol operands and ABI clobbers, register template modifiers, memory address operands, labels, and options for optimizing the assembly code.

Use an x86-64 Linux environment with a recent stable Rust compiler. Each example is a separate complete program. Save one block at a time as `main.rs`. Run `rustc main.rs && ./main`, then `rustc -O main.rs && ./main` to compare the two builds. A successful assertion prints nothing. The examples that print a value describe what to expect.
