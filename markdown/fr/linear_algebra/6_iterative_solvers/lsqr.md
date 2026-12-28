# lsqr

Méthode LSQR pour équations sparse et moindres carrés.

## 📝 Syntaxe

- x = lsqr(A, b)
- x = lsqr(A, b, tol, maxit)
- x = lsqr(A, b, tol, maxit, M1, M2, x0)
- [x, flag, relres, iter, resvec, lsvec] = lsqr(...)

## 📥 Argument d'entrée

- A - une matrice réelle ou complexe single ou double, creuse ou pleine, ou un pointeur de fonction : <b>afun(x, 'notransp')</b> renvoie <b>A\*x</b> et <b>afun(x, 'transp')</b> renvoie <b>A'\*x</b>.
- b - un vecteur second membre flottant réel ou complexe.
- tol - tolérance de convergence scalaire réelle finie. La valeur par défaut est 1e-6.
- maxit - nombre maximal d'itérations, entier positif ou nul.
- M1, M2 - préconditionneurs à droite optionnels : matrices carrées sparse ou pleines, vecteurs diagonaux ou handles de fonction. Les handles de fonction doivent accepter un vecteur et un indicateur de transposition.
- x0 - vecteur initial optionnel.

## 📤 Argument de sortie

- x - vecteur solution calculé.
- flag - 0 si la convergence est atteinte, 1 si maxit est atteint, 4 en cas de rupture numérique.
- relres - norme relative du résidu.
- iter - nombre d'itérations.
- resvec - historique des normes de résidu.
- lsvec - historique estime du résidu moindres carrés.

## 📄 Description


<b>lsqr</b> résout des équations sparse et des problèmes de moindres carrés avec une méthode de bidiagonalisation de Lanczos. 

La méthode prend en charge les matrices sparse double, single, double complexes et single complexes, carrées ou rectangulaires. 

<b>M1</b> et <b>M2</b> sont des préconditionneurs à droite. Ils peuvent être des vecteurs diagonaux, des matrices carrées sparse ou pleines, ou des handles de fonction acceptant un vecteur et l'indicateur de transposition <b>'notransp'</b> ou <b>'transp'</b>. 

<b>resvec</b> stocke les normes de résidu et <b>lsvec</b> stocke les normes des résidus des équations normales à chaque itération. 

Si <b>M1</b>, <b>M2</b> ou <b>x0</b> est complexe, le calcul utilise le chemin complexe adapté.

## 💡 Exemples



```matlab
A = sparse([1 0; 0 1; 1 1; 2 -1]);
b = [1; 2; 4; 1];
[x, flag, relres, iter] = lsqr(A, b, 1e-12, 20)

```
Moindres carrés sparse single avec preconditionnement diagonal.

```matlab
A = sparse(single([1 0; 0 1; 1 1]));
b = single([1; 2; 3]);
M = single([1; 2]);
[x, flag] = lsqr(A, b, 1e-6, 20, M)
```
Moindres carrés avec préconditionneurs à droite séparés.

```matlab
A = sparse([1 0; 0 1; 1 1; 2 -1]);
b = [1; 2; 4; 1];
M1 = [2 0; 0 1];
M2 = [1 0.5; 0 3];
[x, flag, relres, iter] = lsqr(A, b, 1e-12, 20, M1, M2)
```


## 🔗 Voir aussi

[lsmr](../../linear_algebra/6_iterative_solvers/lsmr.md), [gmres](../../linear_algebra/6_iterative_solvers/gmres.md), [bicgstab](../../linear_algebra/6_iterative_solvers/bicgstab.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |
| 2.0.0   | ajout de la couverture single, single complexe, préconditionneur à droite, vecteur initial et historique des résidus. |
| 2.0.0   | A peut être une matrice pleine ou un pointeur de fonction |

<!--
## 👤 Auteur

Allan CORNET
-->
