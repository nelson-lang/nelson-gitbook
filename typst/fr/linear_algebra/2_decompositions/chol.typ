#import "../nelson_help.typ": *

= chol <linear_algebra:2_decompositions.chol>

Factorisation de Cholesky.

== Syntaxe

- #raw("F = chol(A)");
- #raw("F = chol(A, triangle)");
- #raw("[F, p] = chol(...)");

== Argument d'entrée

/ A: une matrice : carrée et définie positive (symétrique définie positive).
/ triangle: un vecteur de caractères ou une chaîne : 'upper' (par défaut) ou 'lower', sans distinction de casse et éventuellement abrégé.

== Argument de sortie

/ F: Cholesky factor.

== Description

#strong[F \= chol(A)]; factorise la matrice symétrique définie positive #strong[A]; en une matrice triangulaire supérieure #strong[F]; telle que #strong[A \= F' \* F];.

 Les matrices sparse single et sparse single complexes définies positives sont prises en charge. Le facteur retourne conserve le stockage sparse et la précision de l'entrée.

 #strong[\[F, p\] \= chol(A)]; ne lève pas d'erreur quand la factorisation échoue : #strong[p]; est l'indice du premier pivot en échec (0 en cas de succès) et #strong[F]; contient le facteur des #strong[p]; - 1 premières lignes et colonnes. Pour une matrice #strong[A]; creuse, #strong[F]; garde toutes ses colonnes : il a #strong[p]; - 1 lignes (colonnes avec 'lower'), sauf pour une matrice réelle tridiagonale dont toutes les sous- et sur-diagonales sont présentes : son facteur reste carré, avec des lignes nulles à partir de #strong[p];.

 Un élément diagonal d'une matrice #strong[A]; complexe dont la partie imaginaire est non nulle échoue comme un pivot non positif.

 #strong[F \= chol(A, 'lower')]; utilise le triangle inférieur de #strong[A]; et retourne une matrice triangulaire inférieure F telle que #strong[A \= F \* F'];.


== Exemples

``````matlab
A = [10 0 10; 0 20 0; 10 0 30];
F = chol(A)

``````

Factorisation Cholesky sparse single complexe.

``````matlab
A = sparse(single([4 1i; -1i 3]));
R = chol(A)
``````


== Voir aussi

#nlink(<linear_algebra:1_linear_systems.det>)[det];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [prise en charge des matrices sparse single et sparse single complexes.],
  [2.0.0], [ajout de l'option de triangle 'upper' ou 'lower'],
)

// Auteur: Allan CORNET
