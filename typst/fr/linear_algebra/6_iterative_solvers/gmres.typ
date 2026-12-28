#import "../nelson_help.typ": *

= gmres <linear_algebra:6_iterative_solvers.gmres>

Méthode du résidu minimal generalise.

== Syntaxe

- #raw("x = gmres(A, b)");
- #raw("x = gmres(A, b, restart, tol, maxit)");
- #raw("x = gmres(A, b, restart, tol, maxit, M1, M2, x0)");
- #raw("[x, flag, relres, iter, resvec] = gmres(...)");

== Argument d'entrée

/ A: une matrice carrée réelle ou complexe single ou double, creuse ou pleine, ou un pointeur de fonction renvoyant #strong[A\*x];.
/ b: un vecteur second membre flottant réel ou complexe.
/ restart: longueur de redémarrage, entière positive. Une valeur vide utilise la dimension de la matrice.
/ tol: tolérance de convergence scalaire réelle finie. La valeur par défaut est 1e-6.
/ maxit: nombre maximal d'itérations externes, entier positif ou nul.
/ M1, M2: préconditionneurs optionnels : matrices carrées sparse ou pleines, facteurs triangulaires sparse, vecteurs diagonaux ou handles de fonction retournant des vecteurs.
/ x0: vecteur initial optionnel.

== Argument de sortie

/ x: vecteur solution calculé.
/ flag: 0 si la convergence est atteinte, 1 si maxit est atteint, 4 en cas de rupture numérique.
/ relres: norme relative du résidu.
/ iter: vecteur ligne a deux éléments \[outer inner\] indiquant l'itération de convergence.
/ resvec: historique des normes de résidu.

== Description

#strong[gmres]; résout #strong[A \* x \= b]; avec la méthode redémarrée du résidu minimal generalise.

 La méthode prend en charge les matrices sparse double, single, double complexes et single complexes.

 Les préconditionneurs peuvent être fournis sous forme de vecteurs diagonaux, de facteurs triangulaires sparse, de matrices carrées sparse ou pleines, ou de handles de fonction retournant des vecteurs. Les diagonales nulles et les dimensions incompatibles sont rejetées avant l'itération.

 #strong[flag]; vaut 0 en cas de convergence, 1 lorsque la limite d'itérations est atteinte et 4 lorsqu'une rupture numérique est détectée.

 Si #strong[M1];, #strong[M2]; ou #strong[x0]; est complexe, le calcul utilise le chemin complexe adapté.


== Exemples

``````matlab
A = sparse([4 1 0; 2 3 1; 0 1 2]);
b = [1; 2; 3];
[x, flag, relres, iter] = gmres(A, b, [], 1e-12, 20)

``````

``````matlab
A = sparse([4 1 0; 2 3 1; 0 1 2]);
b = [1; 2; 3];
[L, U] = ilu(A);
x = gmres(A, b, [], 1e-12, 20, L, U)

``````

Résolution avec préconditionneurs matriciels séparés.

``````matlab
A = sparse([4 1; 2 3]);
b = [5; 5];
M1 = [2 0; 0 1];
M2 = [2 0.5; 2 3];
[x, flag, relres, iter] = gmres(A, b, [], 1e-12, 10, M1, M2)
``````

Résolution sparse single complexe avec preconditionnement diagonal.

``````matlab
A = sparse(single([4 1i; -1i 3]));
b = single([1; 2]);
M = sparse(single(diag([4 3])));
[x, flag] = gmres(A, b, [], 1e-6, 20, M)
``````


== Voir aussi

#nlink(<linear_algebra:6_iterative_solvers.bicgstab>)[bicgstab];, #nlink(<linear_algebra:7_preconditioners.ilu>)[ilu];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
  [2.0.0], [ajout de la couverture single, single complexe, préconditionneur, vecteur initial et rupture numérique.],
  [2.0.0], [A peut être une matrice pleine ou un pointeur de fonction],
)

// Auteur: Allan CORNET
