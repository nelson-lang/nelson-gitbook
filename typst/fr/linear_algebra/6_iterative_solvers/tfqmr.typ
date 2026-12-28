#import "../nelson_help.typ": *

= tfqmr <linear_algebra:6_iterative_solvers.tfqmr>

Méthode du quasi-résidu minimal sans transposée.

== Syntaxe

- #raw("x = tfqmr(A, b)");
- #raw("x = tfqmr(A, b, tol, maxit, M1, M2, x0)");
- #raw("[x, flag, relres, iter, resvec] = tfqmr(...)");

== Argument d'entrée

/ A: une matrice carrée (pleine ou creuse) ou un pointeur de fonction renvoyant #strong[A\*x];.
/ b: second membre en vecteur colonne.
/ tol: tolérance sur le résidu relatif. Par défaut : 1e-6.
/ maxit: nombre maximal d'itérations. Par défaut : #strong[min(n, 20)];.
/ M1, M2: préconditionneurs (matrices ou pointeurs de fonction renvoyant #strong[M\\x];) ; le système est préconditionné à droite par #strong[M \= M1\*M2];.
/ x0: estimation initiale. Par défaut : zéros.

== Argument de sortie

/ x: la solution, ou l'itéré de plus petit résidu si la méthode n'a pas convergé.
/ flag: 0 : convergence, 1 : #strong[maxit]; atteint, 4 : échec de la méthode.
/ relres: résidu relatif #strong[norm(b - A\*x) \/ norm(b)];.
/ iter: numéro d'itération de #strong[x];.
/ resvec: norme du résidu à chaque demi-itération, en commençant par #strong[norm(b - A\*x0)];.

== Description

#strong[x \= tfqmr(A, b)]; résout le système carré #strong[A\*x \= b]; par la méthode du quasi-résidu minimal sans transposée. Elle n'utilise que des produits par #strong[A];, jamais par sa transposée.

 Chaque itération a deux demi-pas ; le vrai résidu est contrôlé à chaque demi-pas et stocké dans #strong[resvec];. Les entrées peuvent être des gpuArray.


== Exemple

``````matlab
n = 20;
e = ones(n, 1);
A = spdiags([-e, 2.5 * e, -0.5 * e], -1:1, n, n);
b = (1:n).';
[x, flag, relres, iter] = tfqmr(A, b, 1e-8, 30)
``````


== Voir aussi

#nlink(<linear_algebra:6_iterative_solvers.qmr>)[qmr];, #nlink(<linear_algebra:6_iterative_solvers.bicgstab>)[bicgstab];, #nlink(<linear_algebra:6_iterative_solvers.gmres>)[gmres];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
