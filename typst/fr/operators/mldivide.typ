#import "nelson_help.typ": *

= mldivide <operators:mldivide>

Division matricielle gauche, opérateur \\

== Syntaxe

- #raw("C = mldivide(A, B)");
- #raw("C = A \\ B");

== Argument d'entrée

/ A: une variable, une table ou une timetable. Lorsque l'autre opérande est une table ou une timetable, cet argument doit être un scalaire.
/ B: une variable, une table ou une timetable. Lorsque l'autre opérande est une table ou une timetable, cet argument doit être un scalaire.

== Argument de sortie

/ C: résultat de A \\ B

== Description

#strong[C \= mldivide(A, B)]; retourne la division matricielle gauche de A et B.

 Pour des matrices denses, une matrice #strong[A]; triangulaire est résolue par substitution avant ou arrière, une matrice #strong[A]; symétrique ou hermitienne définie positive utilise une factorisation de Cholesky, et toute autre matrice carrée #strong[A]; utilise une factorisation LU avec pivot partiel. Quand #strong[A]; est singulière, le résultat de la LU est retourné tel quel : il peut contenir des valeurs Inf ou NaN, et l'avertissement #strong[Nelson:singularMatrix]; est émis. Quand #strong[A]; est presque singulière, l'avertissement #strong[Nelson:nearlySingularMatrix]; donne l'inverse du conditionnement RCOND.

 Pour une matrice #strong[A]; dense rectangulaire, la solution au sens des moindres carrés vient d'une factorisation QR avec pivot sur les colonnes. Quand #strong[A]; est de rang déficient, la solution de base est retournée : les colonnes dépendantes reçoivent la valeur 0 et l'avertissement #strong[Nelson:rankDeficientMatrix]; donne le rang et la tolérance #strong[max(m, n) \* eps \* abs(R(1, 1))]; (dix fois plus grande pour des données complexes). Utilisez #strong[pinv]; pour obtenir plutôt la solution de norme minimale.

 Quand le résultat est complexe et que toutes ses parties imaginaires sont nulles, il est retourné sous forme de tableau réel.

 Pour les matrices sparse flottantes, Nelson utilise les solveurs sparse Eigen disponibles. Les systèmes symétriques définis positifs utilisent des chemins de Cholesky sparse, les systèmes hermitiens ou symétriques indéfinis peuvent utiliser LDLT sparse, les systèmes carrés généraux utilisent LU sparse, et les systèmes rectangulaires utilisent QR sparse ou un repli itératif de moindres carrés.

 Les matrices sparse double, single, double complexes et single complexes sont prises en charge. Les entrées réelles et complexes compatibles sont promues vers la classe complexe correspondante. Les seconds membres sparse conservent le stockage sparse lorsque le résultat peut être représenté de cette manière.

 Les systèmes sparse rectangulaires retournent une solution de moindres carrés pour les systèmes surdetermines et une solution sparse compatible pour les systèmes sous-déterminés lorsque le système est exactement satisfiable.

 Les diagonales singulières et les systèmes sparse structurellement nuls émettent des avertissements clairs et retournent des valeurs #strong[Inf]; ou #strong[NaN]; lorsque les divisions scalaires les imposent.

 Lorsqu'un opérande est une table ou une timetable et que l'autre est un scalaire, #strong[A \\ B]; est une opération élément par élément appliquée à chaque variable, identique à #strong[A .\\ B]; : les noms de variables, les unités et les temps de ligne sont conservés. Toute autre combinaison avec une table ou une timetable (deux tables, ou une table et un tableau non scalaire) provoque une erreur : utilisez #strong[.\\]; à la place.


== Exemples

``````matlab
B = ones(3, 4)
A = B *2
A \ B
``````

Résolution sparse single.

``````matlab
A = sparse(single([4 1; 2 3]));
b = single([1; 2]);
x = A \ b
``````

Résolution sparse single complexe avec second membre sparse.

``````matlab
A = sparse(single([3 + 1i 1; 0 2 - 1i]));
B = sparse(single([4 + 2i 0; 3 - 1i 1]));
X = A \ B
full(A * X)
``````

Résolution sparse single complexe hermitienne indéfinie.

``````matlab
A = sparse(single([0 1 + 2i; 1 - 2i 3]));
B = sparse(single([1 + 1i 0; 2 - 1i 1]));
X = A \ B
full(A * X)
``````

Résolution sparse rectangulaire au sens des moindres carrés.

``````matlab
A = sparse([1 0; 0 1; 1 1; 2 -1]);
b = [1; 2; 4; 1];
x = A \ b
norm(A * x - b)
``````

Système sparse sous-détermine avec solution sparse exacte.

``````matlab
A = sparse([1 2 0; 0 4 3]);
b = sparse([8; 18]);
x = A \ b
full(A * x)
``````

Opération élément par élément entre une table et un scalaire.

``````matlab
T = table([1; 2], [4; 8]);
2 \ T
``````

Systèmes denses singulier et de rang déficient.

``````matlab
x1 = [1 2; 2 4] \ [1; 1]
x2 = [1 2; 2 4; 3 6] \ [1; 1; 1]
``````


== Voir aussi

#nlink(<operators:ldivide>)[ldivide];, #nlink(<operators:mrdivide>)[mrdivide];, #nlink(<table:1_create_convert_tables.table>)[table];, #nlink(<table:1_create_convert_tables.timetable>)[timetable];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [documentation des resolutions sparse Eigen pour les cas single, single complexes, carrés, rectangulaires, sous-déterminés et avec second membre sparse.],
  [2.0.0], [opérandes table et timetable combinés avec un scalaire (opération élément par élément).],
  [2.0.0], [les systèmes denses singuliers retournent le résultat de la LU et les systèmes de rang déficient la solution de base.],
)

// Auteur: Allan CORNET
