# chol

Factorisation de Cholesky.

## 📝 Syntaxe

- F = chol(A)
- F = chol(A, triangle)
- [F, p] = chol(...)

## 📥 Argument d'entrée

- A - une matrice : carrée et définie positive (symétrique définie positive).
- triangle - un vecteur de caractères ou une chaîne : 'upper' (par défaut) ou 'lower', sans distinction de casse et éventuellement abrégé.

## 📤 Argument de sortie

- F - Cholesky factor.

## 📄 Description


<b>F = chol(A)</b> factorise la matrice symétrique définie positive <b>A</b> en une matrice triangulaire supérieure <b>F</b> telle que <b>A = F' \* F</b>. 

Les matrices sparse single et sparse single complexes définies positives sont prises en charge. Le facteur retourne conserve le stockage sparse et la précision de l'entrée. 

<b>[F, p] = chol(A)</b> ne lève pas d'erreur quand la factorisation échoue : <b>p</b> est l'indice du premier pivot en échec (0 en cas de succès) et <b>F</b> contient le facteur des <b>p</b> - 1 premières lignes et colonnes. Pour une matrice <b>A</b> creuse, <b>F</b> garde toutes ses colonnes : il a <b>p</b> - 1 lignes (colonnes avec 'lower'), sauf pour une matrice réelle tridiagonale dont toutes les sous- et sur-diagonales sont présentes : son facteur reste carré, avec des lignes nulles à partir de <b>p</b>. 

Un élément diagonal d'une matrice <b>A</b> complexe dont la partie imaginaire est non nulle échoue comme un pivot non positif. 

<b>F = chol(A, 'lower')</b> utilise le triangle inférieur de <b>A</b> et retourne une matrice triangulaire inférieure F telle que <b>A = F \* F'</b>.

## 💡 Exemples



```matlab
A = [10 0 10; 0 20 0; 10 0 30];
F = chol(A)

```
Factorisation Cholesky sparse single complexe.

```matlab
A = sparse(single([4 1i; -1i 3]));
R = chol(A)
```


## 🔗 Voir aussi

[det](../../linear_algebra/1_linear_systems/det.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | prise en charge des matrices sparse single et sparse single complexes. |
| 2.0.0   | ajout de l'option de triangle 'upper' ou 'lower' |

<!--
## 👤 Auteur

Allan CORNET
-->
