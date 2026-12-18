# Einführung

In diesem Lab werden wir uns mit unsicheren Operationen in Rust befassen, die verwendet werden, um Compiler-Schutzmechanismen zu umgehen und typischerweise für das Dereferenzieren von rohen Zeigern, das Aufrufen unsicherer Funktionen, das Zugreifen auf oder Ändern von statischen veränderlichen Variablen und das Implementieren unsicherer Traits verwendet werden. Diese Operationen sollten in einer Codebasis minimiert werden, um die Sicherheit zu gewährleisten.

> **Hinweis:** Wenn das Lab keinen Dateinamen angibt, können Sie einen beliebigen Dateinamen verwenden. Beispielsweise können Sie `main.rs` verwenden und es mit `rustc main.rs && ./main` kompilieren und ausführen.
