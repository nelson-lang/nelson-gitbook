# lscov

Solution des moindres carrés avec covariance connue.

## 📝 Syntaxe

- x = lscov(A, b)
- x = lscov(A, b, w)
- x = lscov(A, b, V)
- x = lscov(A, b, V, alg)
- [x, stdx, mse, S] = lscov(...)

## 📥 Argument d'entrée

- A - une matrice m x n single ou double.
- b - une matrice single ou double à m lignes.
- w - un vecteur de m poids positifs ou nuls.
- V - une matrice de covariance m x m symétrique semi-définie positive.
- alg - <b>'chol'</b> (par défaut) ou <b>'orth'</b>.

## 📤 Argument de sortie

- x - la solution des moindres carrés.
- stdx - erreurs types estimées de <b>x</b>.
- mse - erreur quadratique moyenne des résidus pondérés.
- S - matrice de covariance estimée de <b>x</b> (seulement pour <b>b</b> à une colonne).

## 📄 Description


<b>x = lscov(A, b)</b> renvoie la solution des moindres carrés ordinaires de <b>A \* x = b</b>. 

<b>x = lscov(A, b, w)</b> minimise <b>sum(w .\* (b - A\*x).^2)</b>. <b>x = lscov(A, b, V)</b> minimise <b>(b - A\*x)' \* inv(V) \* (b - A\*x)</b>. Quand <b>V</b> est singulière, les observations de variance nulle sont ajustées exactement. 

<b>mse</b> est la somme des carrés des résidus pondérés divisée par le nombre de degrés de liberté <b>m - rank(A)</b>, ou 0 s'il n'y en a pas. <b>stdx</b> et <b>S</b> sont mis à l'échelle par <b>mse</b>. 

Quand <b>A</b> est de rang déficient, un avertissement est affiché et les coefficients dépendants sont mis à zéro. <b>alg</b> est accepté pour compatibilité : les deux valeurs utilisent la même factorisation.

## 💡 Exemple



```matlab
A = [1 1; 1 2; 1 3];
b = [1; 2; 2];
[x, stdx, mse] = lscov(A, b)
xw = lscov(A, b, [1; 2; 1])
```


## 🔗 Voir aussi

[lsqminnorm](../../linear_algebra/1_linear_systems/lsqminnorm.md), [linsolve](../../linear_algebra/1_linear_systems/linsolve.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
