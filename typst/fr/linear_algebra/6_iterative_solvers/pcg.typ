#import "../nelson_help.typ": *

= pcg <linear_algebra:6_iterative_solvers.pcg>

Méthode des gradients conjugues préconditionnés.

== Syntaxe

- #raw("x = pcg(A, b)");
- #raw("x = pcg(A, b, tol, maxit)");
- #raw("x = pcg(A, b, tol, maxit, M1, M2, x0)");
- #raw("[x, flag, relres, iter, resvec] = pcg(...)");

== Argument d'entrée

/ A: une matrice carrée réelle ou complexe single ou double, symétrique ou hermitienne définie positive, creuse ou pleine, ou un pointeur de fonction renvoyant #strong[A\*x];.
/ b: un vecteur second membre flottant.
/ tol: tolérance de convergence scalaire réelle finie. La valeur par défaut est 1e-6.
/ maxit: nombre maximal d'itérations, entier positif ou nul.
/ M1, M2: matrices sparse optionnelles de preconditionnement ou vecteurs diagonaux.
/ x0: vecteur initial optionnel.

== Argument de sortie

/ x: vecteur solution calculé.
/ flag: 0 si la convergence est atteinte, 1 si maxit est atteint, 4 en cas de rupture numérique.
/ relres: norme relative du résidu.
/ iter: nombre d'itérations.
/ resvec: historique des normes de résidu.

== Description

#strong[pcg]; résout #strong[A \* x \= b]; avec la méthode des gradients conjugues préconditionnés.

 La méthode est destinée aux matrices sparse flottantes symétriques ou hermitiennes définies positives.

 Les matrices sparse single et sparse single complexes sont prises en charge. Si #strong[M1];, #strong[M2]; ou #strong[x0]; est complexe, le calcul utilise le chemin complexe adapté.


== Exemples

``````matlab
A = sparse([4 -1 0; -1 4 -1; 0 -1 3]);
b = [15; 10; 10];
[x, flag, relres, iter] = pcg(A, b, 1e-12, 20)

``````

``````matlab
A = sparse([4 -1 0; -1 4 -1; 0 -1 3]);
b = [15; 10; 10];
L = ichol(A);
[x, flag, relres, iter] = pcg(A, b, 1e-12, 20, L, L')

``````

Résolution sparse single complexe avec ichol.

``````matlab
A = sparse(single([4 1i; -1i 3]));
b = single([1; 2]);
L = ichol(A);
[x, flag] = pcg(A, b, 1e-6, 20, L, L')
``````


== Voir aussi

#nlink(<linear_algebra:6_iterative_solvers.bicgstab>)[bicgstab];, #nlink(<linear_algebra:7_preconditioners.ichol>)[ichol];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
  [2.0.0], [prise en charge des données sparse single et sparse single complexes.],
  [2.0.0], [A peut être une matrice pleine ou un pointeur de fonction],
)

// Auteur: Allan CORNET
