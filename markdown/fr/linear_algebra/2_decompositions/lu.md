# lu

Factorisation LU d'une matrice.

## 📝 Syntaxe

- [L, U] = lu(A)
- [L, U, P] = lu(A)
- Y = lu(A)
- [L, U, p] = lu(A, outputForm)
- [L, U, P, Q] = lu(S)
- [L, U, P, Q, D] = lu(S)
- [L, U, P] = lu(S, thresh)
- [L, U, P, Q] = lu(S, thresh, outputForm)

## 📥 Argument d'entrée

- A - une matrice, carrée ou non : simple ou double précision, réelle ou complexe, pleine ou creuse.
- outputForm - un vecteur de caractères ou une chaîne : 'matrix' (par défaut) ou 'vector'. Le début de l'un de ces mots suffit, sans tenir compte de la casse.
- S - une matrice creuse : simple ou double précision, réelle ou complexe.
- thresh - seuil de pivot entre 0 et 1 : un scalaire avec trois sorties ou moins (1 par défaut), un scalaire ou un vecteur de deux éléments avec quatre ou cinq sorties ([0.1, 0.001] par défaut).

## 📤 Argument de sortie

- L - Facteur triangulaire inférieur : matrice (même type que A)
- U - Facteur triangulaire supérieur : matrice (même type que A).
- P - Permutation des lignes : matrice réelle (même précision que A), ou vecteur ligne de double si outputForm vaut 'vector'.
- Q - Permutation des colonnes : matrice creuse réelle (même précision que S), ou vecteur ligne de double si outputForm vaut 'vector'.
- D - Mise à l'échelle des lignes : matrice diagonale creuse réelle (même précision que S).

## 📄 Description


<b>[L, U] = lu(A)</b> décompose une matrice pleine <b>A</b> en deux matrices : une matrice triangulaire supérieure <b>U</b> et une matrice triangulaire inférieure permutée <b>L</b>. 

Cette factorisation satisfait l'équation <b>A = L \* U</b>. 

<b>[L, U, P] = lu(A)</b> : avec trois arguments de sortie, la fonction fournit une matrice de permutation <b>P</b> en plus de la matrice triangulaire inférieure unitaire <b>L</b> et de la matrice triangulaire supérieure <b>U</b>. 

Cette factorisation s'exprime comme <b>A = P'LU</b>, où <b>L</b> est triangulaire inférieure unitaire et <b>U</b> est triangulaire supérieure. 

Les matrices sparse single et sparse single complexes sont prises en charge. Les facteurs retournés conservent le stockage sparse et la précision de l'entrée. 

Avec <b>outputForm</b> égal à <b>'vector'</b>, <b>P</b> est retourné sous la forme d'un vecteur ligne <b>p</b> d'indices de lignes tel que <b>A(p, :) = L \* U</b>. 

<b>[L, U, P, Q] = lu(S)</b> pour une matrice creuse <b>S</b> retourne aussi une permutation des colonnes <b>Q</b> choisie pour garder <b>L</b> et <b>U</b> creuses, avec <b>P \* S \* Q = L \* U</b>. 

<b>[L, U, P, Q, D] = lu(S)</b> retourne aussi une matrice diagonale de mise à l'échelle <b>D</b> avec <b>P \* (D \\ S) \* Q = L \* U</b>. Chaque terme diagonal de <b>D</b> est la somme des valeurs absolues (\|partie réelle\| + \|partie imaginaire\|) d'une ligne de <b>S</b>, ou 1 pour une ligne vide. 

<b>thresh</b> règle le choix du pivot pour les matrices creuses. Avec trois sorties ou moins, la ligne courante reste le pivot si son module vaut au moins <b>thresh</b> fois le plus grand candidat ; 1 donne le pivot partiel. Avec quatre ou cinq sorties, <b>thresh(1)</b> est la tolérance de pivot entre les lignes et <b>thresh(2)</b> la tolérance pour garder un pivot diagonal. Des valeurs faibles favorisent le creux au détriment de la stabilité numérique. 

Avec <b>outputForm</b> égal à <b>'vector'</b>, <b>Q</b> est aussi retourné sous la forme d'un vecteur ligne <b>q</b> tel que <b>S(p, q) = L \* U</b>. 

Pour une matrice creuse, une colonne sans pivot utilisable donne un zéro sur la diagonale de <b>U</b> ; aucune erreur n'est levée. 

Les valeurs <b>NaN</b> et <b>Inf</b> sont acceptées et se propagent dans les facteurs. Le pivot est le premier élément de plus grand module de sa colonne : un <b>NaN</b> ne devient pivot que s'il est le premier candidat. 

Pour une matrice <b>A</b> creuse avec trois sorties ou moins, un candidat <b>NaN</b> est toujours choisi comme pivot, celui de plus petit indice de ligne en premier. Avec quatre ou cinq sorties, un <b>NaN</b> dans la colonne fait échouer le test de seuil pour toutes les lignes, et le pivot est l'élément diagonal ou la ligne qui a le moins d'éléments. 

Les matrices pleines d'au plus 16 lignes et colonnes (8 pour des données complexes) sont factorisées par un algorithme non bloqué qui arrondit chaque opération dans un ordre fixe, sans multiplication-addition fusionnée : les facteurs sont les mêmes sur toutes les plateformes. Les matrices plus grandes utilisent LAPACK.

## Fonction(s) utilisée(s)

LAPACK dgetrf, LAPACK sgetrf, LAPACK zgetrf, LAPACK cgetrf

## 💡 Exemples



```matlab
A = magic(5)
[L, U] = lu(A)
L * U

```


```matlab
A = magic(5)
[L, U, P] = lu(A);
subplot(1, 2, 1)
spy(L)
title('L factor')
subplot(1, 2, 2)
spy(U)
title('U factor')

```
<img src="lu.svg" align="middle"/>
Factorisation LU sparse single.

```matlab
A = sparse(single([4 1; 2 3]));
[L, U, P] = lu(A)
```
Permutation des lignes sous forme de vecteur.

```matlab
A = [2 1 0; 4 3 1; 1 5 9];
[L, U, p] = lu(A, 'vector')
A(p, :) - L * U
```
Factorisation creuse avec permutation des colonnes et mise à l'échelle des lignes.

```matlab
S = sparse([4 1 0 0; 1 5 2 0; 0 2 6 3; 1 0 3 7]);
[L, U, P, Q, D] = lu(S);
norm(full(P * (D \ S) * Q - L * U), 1)
[L, U, p, q] = lu(S, 'vector');
norm(full(S(p, q) - L * U), 1)
```


## 🔗 Voir aussi

[cond](../../linear_algebra/5_matrix_properties/cond.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.1.0   | version initiale |
| 2.0.0   | prise en charge des matrices sparse single et sparse single complexes. |
| 2.0.0   | ajout de outputForm 'matrix' ou 'vector' |
| 2.0.0   | ajout de quatre et cinq sorties et du seuil de pivot pour les matrices creuses |

<!--
## 👤 Auteur

Allan CORNET
-->
