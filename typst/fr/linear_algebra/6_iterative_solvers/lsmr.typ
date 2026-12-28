#import "../nelson_help.typ": *

= lsmr <linear_algebra:6_iterative_solvers.lsmr>

Méthode LSMR pour équations sparse et moindres carrés.

== Syntaxe

- #raw("x = lsmr(A, b)");
- #raw("x = lsmr(A, b, tol, maxit)");
- #raw("x = lsmr(A, b, tol, maxit, M1, M2, x0)");
- #raw("[x, flag, relres, iter, resvec, lsvec] = lsmr(...)");

== Argument d'entrée

/ A: une matrice réelle ou complexe single ou double, creuse ou pleine, ou un pointeur de fonction : #strong[afun(x, 'notransp')]; renvoie #strong[A\*x]; et #strong[afun(x, 'transp')]; renvoie #strong[A'\*x];.
/ b: un vecteur second membre flottant réel ou complexe.
/ tol: tolérance de convergence scalaire réelle finie. La valeur par défaut est 1e-6.
/ maxit: nombre maximal d'itérations, entier positif ou nul.
/ M1, M2: préconditionneurs à droite optionnels : matrices carrées sparse ou pleines, vecteurs diagonaux ou handles de fonction. Les handles de fonction doivent accepter un vecteur et un indicateur de transposition.
/ x0: vecteur initial optionnel.

== Argument de sortie

/ x: vecteur solution calculé.
/ flag: 0 si la convergence est atteinte, 1 si maxit est atteint, 4 en cas de rupture numérique.
/ relres: norme relative du résidu.
/ iter: nombre d'itérations.
/ resvec: historique des normes de résidu.
/ lsvec: historique des normes du résidu des équations normales.

== Description

#strong[lsmr]; résout des équations sparse et des problèmes de moindres carrés avec une méthode de bidiagonalisation de Golub-Kahan.

 La méthode prend en charge les matrices sparse double, single, double complexes et single complexes, carrées ou rectangulaires.

 #strong[M1]; et #strong[M2]; sont des préconditionneurs à droite. Ils peuvent être des vecteurs diagonaux, des matrices carrées sparse ou pleines, ou des handles de fonction acceptant un vecteur et l'indicateur de transposition #strong['notransp']; ou #strong['transp'];.

 #strong[resvec]; stocke les normes de résidu et #strong[lsvec]; stocke les estimations du résidu de moindres carrés à chaque itération.

 Si #strong[M1];, #strong[M2]; ou #strong[x0]; est complexe, le calcul utilise le chemin complexe adapté.


== Exemples

``````matlab
A = sparse([1 0; 0 1; 1 1; 2 -1]);
b = [1; 2; 4; 1];
[x, flag, relres, iter] = lsmr(A, b, 1e-12, 20)

``````

Moindres carrés sparse single avec preconditionnement diagonal.

``````matlab
A = sparse(single([1 0; 0 1; 1 1]));
b = single([1; 2; 3]);
M = single([1; 2]);
[x, flag] = lsmr(A, b, 1e-6, 20, M)
``````

Moindres carrés avec préconditionneurs à droite séparés.

``````matlab
A = sparse([1 0; 0 1; 1 1; 2 -1]);
b = [1; 2; 4; 1];
M1 = [2 0; 0 1];
M2 = [1 0.5; 0 3];
[x, flag, relres, iter] = lsmr(A, b, 1e-12, 20, M1, M2)
``````


== Voir aussi

#nlink(<linear_algebra:6_iterative_solvers.lsqr>)[lsqr];, #nlink(<linear_algebra:6_iterative_solvers.gmres>)[gmres];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
  [2.0.0], [ajout de la couverture single, single complexe, préconditionneur à droite, vecteur initial et historique des résidus.],
  [2.0.0], [A peut être une matrice pleine ou un pointeur de fonction],
)

// Auteur: Allan CORNET
