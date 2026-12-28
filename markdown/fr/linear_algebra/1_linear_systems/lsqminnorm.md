# lsqminnorm

Solution des moindres carrés de norme minimale d'un système linéaire.

## 📝 Syntaxe

- X = lsqminnorm(A, B)
- X = lsqminnorm(A, B, tol)
- X = lsqminnorm(..., rankWarn)

## 📥 Argument d'entrée

- A - une matrice single ou double (une entrée creuse est convertie en pleine).
- B - une matrice single ou double avec autant de lignes que <b>A</b>.
- tol - tolérance de rang. Par défaut : <b>max(size(A)) \* eps(norm(A, 'fro'))</b>.
- rankWarn - <b>'nowarn'</b> (par défaut) ou <b>'warn'</b> pour signaler un rang déficient.

## 📤 Argument de sortie

- X - la solution de plus petite norme parmi les solutions des moindres carrés.

## 📄 Description


<b>X = lsqminnorm(A, B)</b> renvoie la solution des moindres carrés de <b>A \* X = B</b> de plus petite norme, y compris quand <b>A</b> est de rang déficient ou a plus de colonnes que de lignes. 

Le rang est fixé par une factorisation QR avec pivotage des colonnes : les valeurs diagonales du facteur triangulaire inférieures ou égales à <b>tol</b> sont ignorées. Une décomposition orthogonale complète donne ensuite la solution de norme minimale. 

Avec <b>'warn'</b>, un avertissement indique le rang quand il est inférieur à <b>min(size(A))</b>.

## 💡 Exemple



```matlab
A = [1 2; 2 4];
b = [1; 2];
x = lsqminnorm(A, b)
norm(x)
```


## 🔗 Voir aussi

[pagelsqminnorm](../../linear_algebra/4_matrix_functions/pagelsqminnorm.md), [pinv](../../elementary_functions/2_elementary_math/pinv.md), [lscov](../../linear_algebra/1_linear_systems/lscov.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
