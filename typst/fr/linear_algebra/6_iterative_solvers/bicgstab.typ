#import "../nelson_help.typ": *

= bicgstab <linear_algebra:6_iterative_solvers.bicgstab>

Méthode des gradients biconjugués stabilises.

== Syntaxe

- #raw("x = bicgstab(A, b)");
- #raw("x = bicgstab(A, b, tol, maxit)");
- #raw("x = bicgstab(A, b, tol, maxit, M1, M2, x0)");
- #raw("[x, flag, relres, iter, resvec] = bicgstab(...)");

== Argument d'entrée

/ A: une matrice carrée réelle ou complexe single ou double, creuse ou pleine, ou un pointeur de fonction renvoyant #strong[A\*x];.
/ b: un vecteur second membre flottant réel ou complexe.
/ tol: tolérance de convergence scalaire réelle finie. La valeur par défaut est 1e-6.
/ maxit: nombre maximal d'itérations, entier positif ou nul.
/ M1, M2: préconditionneurs optionnels : matrices carrées sparse ou pleines, vecteurs diagonaux ou handles de fonction appliquant le préconditionneur a un vecteur.
/ x0: vecteur initial optionnel.

== Argument de sortie

/ x: vecteur solution calculé.
/ flag: 0 si la convergence est atteinte, 1 si maxit est atteint, 4 en cas de rupture numérique.
/ relres: norme relative du résidu.
/ iter: nombre d'itérations. Les valeurs en demi-itération indiquent une convergence après la première étape d'une itération.
/ resvec: historique des normes de résidu, incluant les demi-itérations.

== Description

#strong[bicgstab]; résout #strong[A \* x \= b]; avec la méthode des gradients biconjugués stabilises.

 La méthode prend en charge les matrices sparse double, single, double complexes et single complexes.

 Lorsque #strong[M1]; ou #strong[M2]; est une matrice, le solveur l'appliqué par résolution linéaire interne. Un préconditionneur vectoriel est interprété comme la diagonale d'un préconditionneur carré. Un handle de fonction doit accepter un vecteur en entrée et retourner un vecteur de même longueur.

 Si #strong[M1];, #strong[M2]; ou #strong[x0]; est complexe, le calcul utilise le chemin complexe adapté.


== Exemples

``````matlab
A = sparse([4 1 0; 2 3 1; 0 1 2]);
b = [1; 2; 3];
[x, flag, relres, iter] = bicgstab(A, b, 1e-12, 20)

``````

``````matlab
A = sparse([3 + 1i 1; 0 2 - 1i]);
b = [4 + 2i; 3 - 1i];
x = bicgstab(A, b, 1e-12, 20)

``````

Résolution avec préconditionneur matriciel.

``````matlab
A = sparse([4 1 0; 2 3 1; 0 1 2]);
b = [1; 2; 3];
M = diag(diag(full(A)));
[x, flag] = bicgstab(A, b, 1e-12, 20, M)
``````

Résolution avec préconditionneurs matriciels séparés.

``````matlab
A = sparse([4 1; 2 3]);
b = [5; 5];
M1 = [2 0; 0 1];
M2 = [2 0.5; 2 3];
[x, flag, relres, iter] = bicgstab(A, b, 1e-12, 10, M1, M2)
``````

Résolution sparse single complexe avec préconditionneur ILU.

``````matlab
A = sparse(single([4 1i; 2 3]));
b = single([1; 2]);
[L, U] = ilu(A);
[x, flag] = bicgstab(A, b, 1e-6, 20, L, U)
``````


== Voir aussi

#nlink(<linear_algebra:6_iterative_solvers.pcg>)[pcg];, #nlink(<linear_algebra:7_preconditioners.ilu>)[ilu];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
  [2.0.0], [prise en charge des données sparse single, sparse single complexes, des préconditionneurs matriciels et des handles de fonction.],
  [2.0.0], [A peut être une matrice pleine ou un pointeur de fonction],
)

// Auteur: Allan CORNET
