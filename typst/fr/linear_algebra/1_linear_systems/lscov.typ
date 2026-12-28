#import "../nelson_help.typ": *

= lscov <linear_algebra:1_linear_systems.lscov>

Solution des moindres carrés avec covariance connue.

== Syntaxe

- #raw("x = lscov(A, b)");
- #raw("x = lscov(A, b, w)");
- #raw("x = lscov(A, b, V)");
- #raw("x = lscov(A, b, V, alg)");
- #raw("[x, stdx, mse, S] = lscov(...)");

== Argument d'entrée

/ A: une matrice m x n single ou double.
/ b: une matrice single ou double à m lignes.
/ w: un vecteur de m poids positifs ou nuls.
/ V: une matrice de covariance m x m symétrique semi-définie positive.
/ alg: #strong['chol']; (par défaut) ou #strong['orth'];.

== Argument de sortie

/ x: la solution des moindres carrés.
/ stdx: erreurs types estimées de #strong[x];.
/ mse: erreur quadratique moyenne des résidus pondérés.
/ S: matrice de covariance estimée de #strong[x]; (seulement pour #strong[b]; à une colonne).

== Description

#strong[x \= lscov(A, b)]; renvoie la solution des moindres carrés ordinaires de #strong[A \* x \= b];.

 #strong[x \= lscov(A, b, w)]; minimise #strong[sum(w .\* (b - A\*x).^2)];. #strong[x \= lscov(A, b, V)]; minimise #strong[(b - A\*x)' \* inv(V) \* (b - A\*x)];. Quand #strong[V]; est singulière, les observations de variance nulle sont ajustées exactement.

 #strong[mse]; est la somme des carrés des résidus pondérés divisée par le nombre de degrés de liberté #strong[m - rank(A)];, ou 0 s'il n'y en a pas. #strong[stdx]; et #strong[S]; sont mis à l'échelle par #strong[mse];.

 Quand #strong[A]; est de rang déficient, un avertissement est affiché et les coefficients dépendants sont mis à zéro. #strong[alg]; est accepté pour compatibilité : les deux valeurs utilisent la même factorisation.


== Exemple

``````matlab
A = [1 1; 1 2; 1 3];
b = [1; 2; 2];
[x, stdx, mse] = lscov(A, b)
xw = lscov(A, b, [1; 2; 1])
``````


== Voir aussi

#nlink(<linear_algebra:1_linear_systems.lsqminnorm>)[lsqminnorm];, #nlink(<linear_algebra:1_linear_systems.linsolve>)[linsolve];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
