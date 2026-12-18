# Einführung

In diesem Lab haben wir eine Implementierung einer verketteten Liste mit `Enum`s in Rust. Die `List`-Enumeration hat zwei Varianten: `Cons`, die einen Knoten mit einem Element und einem Zeiger auf den nächsten Knoten repräsentiert, und `Nil`, das das Ende der verketteten Liste angibt. Die Enumeration hat Methoden wie `new`, um eine leere Liste zu erstellen, `prepend`, um ein Element am Anfang der Liste hinzuzufügen, `len`, um die Länge der Liste zurückzugeben, und `stringify`, um eine Zeichenkettendarstellung der Liste zurückzugeben. Die bereitgestellte Hauptfunktion demonstriert die Verwendung dieser Methoden, um eine verkettete Liste zu erstellen und zu manipulieren.

> **Hinweis:** Wenn das Lab keinen Dateinamen angibt, können Sie einen beliebigen Dateinamen verwenden. Beispielsweise können Sie `main.rs` verwenden und es mit `rustc main.rs && ./main` kompilieren und ausführen.
