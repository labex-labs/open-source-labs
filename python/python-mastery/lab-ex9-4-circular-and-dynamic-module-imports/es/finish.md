# Resumen

En este laboratorio aprendiste conceptos y técnicas fundamentales sobre las importaciones de módulos en Python. Primero exploraste las importaciones circulares y cómo las dependencias circulares entre módulos pueden causar problemas, por lo que deben gestionarse con cuidado. Después implementaste el registro de subclases: un patrón en el que cada subclase se registra en su clase base, sin necesidad de importar directamente las subclases.

También usaste la función `__import__()` para cargar módulos dinámicamente durante la ejecución y solo cuando hacen falta. Esto hace que el código sea más flexible y ayuda a evitar dependencias circulares. Estas técnicas son esenciales para crear paquetes de Python mantenibles con relaciones complejas entre módulos y se usan habitualmente en marcos de trabajo y bibliotecas. Aplicarlas en tus proyectos puede ayudarte a crear estructuras de código más modulares, extensibles y fáciles de mantener.
