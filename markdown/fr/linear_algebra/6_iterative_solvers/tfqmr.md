# tfqmr

Méthode du quasi-résidu minimal sans transposée.

## 📝 Syntaxe

- x = tfqmr(A, b)
- x = tfqmr(A, b, tol, maxit, M1, M2, x0)
- [x, flag, relres, iter, resvec] = tfqmr(...)

## 📥 Argument d'entrée

- A - une matrice carrée (pleine ou creuse) ou un pointeur de fonction renvoyant <b>A\*x</b>.
- b - second membre en vecteur colonne.
- tol - tolérance sur le résidu relatif. Par défaut : 1e-6.
- maxit - nombre maximal d'itérations. Par défaut : <b>min(n, 20)</b>.
- M1, M2 - préconditionneurs (matrices ou pointeurs de fonction renvoyant <b>M\\x</b>) ; le système est préconditionné à droite par <b>M = M1\*M2</b>.
- x0 - estimation initiale. Par défaut : zéros.

## 📤 Argument de sortie

- x - la solution, ou l'itéré de plus petit résidu si la méthode n'a pas convergé.
- flag - 0 : convergence, 1 : <b>maxit</b> atteint, 4 : échec de la méthode.
- relres - résidu relatif <b>norm(b - A\*x) / norm(b)</b>.
- iter - numéro d'itération de <b>x</b>.
- resvec - norme du résidu à chaque demi-itération, en commençant par <b>norm(b - A\*x0)</b>.

## 📄 Description


<b>x = tfqmr(A, b)</b> résout le système carré <b>A\*x = b</b> par la méthode du quasi-résidu minimal sans transposée. Elle n'utilise que des produits par <b>A</b>, jamais par sa transposée. 

Chaque itération a deux demi-pas ; le vrai résidu est contrôlé à chaque demi-pas et stocké dans <b>resvec</b>. Les entrées peuvent être des gpuArray.

## 💡 Exemple



```matlab
n = 20;
e = ones(n, 1);
A = spdiags([-e, 2.5 * e, -0.5 * e], -1:1, n, n);
b = (1:n).';
[x, flag, relres, iter] = tfqmr(A, b, 1e-8, 30)
```


## 🔗 Voir aussi

[qmr](../../linear_algebra/6_iterative_solvers/qmr.md), [bicgstab](../../linear_algebra/6_iterative_solvers/bicgstab.md), [gmres](../../linear_algebra/6_iterative_solvers/gmres.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
