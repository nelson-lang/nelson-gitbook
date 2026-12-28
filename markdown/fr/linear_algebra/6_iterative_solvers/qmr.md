# qmr

Méthode du résidu quasi minimal pour systèmes linéaires sparse.

## 📝 Syntaxe

- x = qmr(A, b)
- x = qmr(A, b, tol, maxit)
- x = qmr(A, b, tol, maxit, M1, M2, x0)
- [x, flag, relres, iter, resvec] = qmr(...)

## 📥 Argument d'entrée

- A - une matrice carrée réelle ou complexe single ou double, creuse ou pleine, ou un pointeur de fonction : <b>afun(x, 'notransp')</b> renvoie <b>A\*x</b> et <b>afun(x, 'transp')</b> renvoie <b>A'\*x</b>.
- b - vecteur second membre.
- tol - tolérance relative sur le résidu. La valeur par défaut est 1e-6.
- maxit - nombre maximal d'itérations.
- M1, M2 - préconditionneurs optionnels : matrices carrées sparse ou pleines, vecteurs diagonaux ou handles de fonction appliquant le préconditionneur ou sa transposée a un vecteur.
- x0 - estimation initiale.

## 📤 Argument de sortie

- x - solution calculée.
- flag - 0 si la convergence est atteinte, 1 si maxit est atteint, 4 en cas de rupture numérique.
- relres - norme relative du résidu.
- iter - nombre d'itérations effectuées.
- resvec - historique des normes de résidu.

## 📄 Description


<b>qmr</b> résout <b>A\*x = b</b> avec la méthode du résidu quasi minimal. 

La méthode vise les systèmes sparse non symétriques. Elle supporte les préconditionneurs matriciels sparse ou pleins, les préconditionneurs diagonaux vectoriels et les handles de fonction. 

Lorsque <b>M1</b> ou <b>M2</b> est une matrice, le solveur l'appliqué par résolution linéaire interne. Un préconditionneur vectoriel est interprété comme la diagonale d'un préconditionneur carré. Un handle de fonction doit accepter un vecteur et un indicateur de transposée, puis retourner un vecteur de même longueur. 

Les matrices sparse single et sparse single complexes sont prises en charge. Si <b>M1</b>, <b>M2</b> ou <b>x0</b> est complexe, le calcul utilise le chemin complexe adapté.

## 💡 Exemples



```matlab
A = sparse([4 1 0; 2 3 1; 0 1 2]);
b = [1; 2; 3];
[x, flag, relres, iter, resvec] = qmr(A, b, 1e-12, 20)

```
Résolution avec préconditionneur matriciel.

```matlab
A = sparse([4 1 0; 2 3 1; 0 1 2]);
b = [1; 2; 3];
M = diag(diag(full(A)));
[x, flag] = qmr(A, b, 1e-12, 20, M)
```
Résolution avec préconditionneurs matriciels séparés.

```matlab
A = sparse([4 1; 2 3]);
b = [5; 5];
M1 = [2 0; 0 1];
M2 = [2 0.5; 2 3];
[x, flag, relres, iter] = qmr(A, b, 1e-12, 10, M1, M2)
```
Résolution sparse single complexe.

```matlab
A = sparse(single([4 1i; 2 3]));
b = single([1; 2]);
[x, flag] = qmr(A, b, 1e-6, 20)
```


## 🔗 Voir aussi

[bicg](../../linear_algebra/6_iterative_solvers/bicg.md), [bicgstab](../../linear_algebra/6_iterative_solvers/bicgstab.md), [gmres](../../linear_algebra/6_iterative_solvers/gmres.md), [ilu](../../linear_algebra/7_preconditioners/ilu.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |
| 2.0.0   | prise en charge des données sparse single, sparse single complexes, des préconditionneurs matriciels et des handles de fonction. |
| 2.0.0   | A peut être une matrice pleine ou un pointeur de fonction |

<!--
## 👤 Auteur

Allan CORNET
-->
