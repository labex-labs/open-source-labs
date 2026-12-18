# Introduction

Dans ce laboratoire, nous explorerons l'assemblage en ligne en Rust avec la macro `asm!` : son utilisation de base, les entrées et sorties, les opérandes de sortie tardive, les registres explicites ou modifiés, les opérandes de symbole et les modifications de registres selon l'ABI, les modificateurs de modèle de registre, les opérandes d'adresse mémoire, les étiquettes et les options d'optimisation.

Utilisez un environnement Linux x86-64 avec une version stable récente de Rust. Chaque exemple est un programme complet indépendant. Enregistrez un seul bloc à la fois dans `main.rs`. Exécutez `rustc main.rs && ./main`, puis `rustc -O main.rs && ./main` pour comparer les deux compilations. Une assertion réussie n'affiche rien ; les exemples qui affichent une valeur indiquent le résultat attendu.
