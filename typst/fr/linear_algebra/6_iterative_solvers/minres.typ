#import "../nelson_help.typ": *

= minres <linear_algebra:6_iterative_solvers.minres>

Méthode du résidu minimal pour systèmes sparse symétriques ou hermitiens.

== Syntaxe

- #raw("x = minres(A, b)");
- #raw("x = minres(A, b, tol, maxit)");
- #raw("x = minres(A, b, tol, maxit, M1, M2, x0)");
- #raw("[x, flag, relres, iter, resvec] = minres(...)");

== Argument d'entrée

/ A: une matrice carrée réelle ou complexe single ou double, symétrique ou hermitienne, creuse ou pleine, ou un pointeur de fonction renvoyant #strong[A\*x];.
/ b: un vecteur second membre flottant.
/ tol: tolérance de convergence scalaire réelle finie. La valeur par défaut est 1e-6.
/ maxit: nombre maximal d'itérations, entier positif ou nul.
/ M1, M2: préconditionneurs optionnels : matrices carrées sparse ou pleines, vecteurs diagonaux, facteurs triangulaires sparse ou handles de fonction retournant des vecteurs. Ils doivent conserver un problème effectif symétrique ou hermitien.
/ x0: vecteur initial optionnel.

== Argument de sortie

/ x: vecteur solution calculé.
/ flag: 0 si la convergence est atteinte, 1 si maxit est atteint, 4 en cas de rupture numérique.
/ relres: norme relative du résidu.
/ iter: nombre d'itérations.
/ resvec: historique des normes de résidu.

== Description

#strong[minres]; résout #strong[A \* x \= b]; avec une méthode Krylov du résidu minimal pour matrices sparse symétriques ou hermitiennes.

 La méthode est utile pour les systèmes symétriques ou hermitiens indéfinis.

 Les matrices sparse single et sparse single complexes sont prises en charge.

 Les préconditionneurs peuvent être des vecteurs diagonaux, des facteurs triangulaires sparse, des matrices carrées sparse ou pleines, ou des handles de fonction retournant des vecteurs. Ils doivent conserver un problème effectif symétrique ou hermitien.

 Si #strong[M1];, #strong[M2]; ou #strong[x0]; est complexe, le calcul utilise le chemin complexe adapté.


== Exemples

``````matlab
A = sparse([0 1; 1 0]);
b = [1; 2];
[x, flag, relres, iter] = minres(A, b, 1e-12, 20)

``````

Résolution avec préconditionneur diagonal dense.

``````matlab
A = sparse([4 -1 0; -1 4 -1; 0 -1 3]);
b = [15; 10; 10];
M = diag(diag(full(A)));
[x, flag] = minres(A, b, 1e-12, 20, M)
``````

Résolution avec préconditionneurs matriciels séparés.

``````matlab
A = sparse([4 -1 0; -1 4 -1; 0 -1 3]);
b = [15; 10; 10];
M1 = diag([2 2 1]);
M2 = diag([2 2 3]);
[x, flag, relres, iter] = minres(A, b, 1e-12, 20, M1, M2)
``````

Résolution sparse single complexe.

``````matlab
A = sparse(single([2 1i; -1i 2]));
b = single([1; 2]);
[x, flag] = minres(A, b, 1e-6, 20)
``````


== Voir aussi

#nlink(<linear_algebra:6_iterative_solvers.pcg>)[pcg];, #nlink(<linear_algebra:6_iterative_solvers.gmres>)[gmres];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
  [2.0.0], [ajout de la couverture single, single complexe, préconditionneur, vecteur initial et rupture numérique.],
  [2.0.0], [A peut être une matrice pleine ou un pointeur de fonction],
)

// Auteur: Allan CORNET
