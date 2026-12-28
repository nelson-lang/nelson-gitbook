# gsvd

Décomposition en valeurs singulières généralisées.

## 📝 Syntaxe

- sigma = gsvd(A, B)
- [U, V, X, C, S] = gsvd(A, B)
- [U, V, X, C, S] = gsvd(A, B, 'econ')

## 📥 Argument d'entrée

- A - une matrice m x p single ou double.
- B - une matrice n x p single ou double.
- 0 ou 'econ' - <b>U</b>, <b>V</b>, <b>C</b> et <b>S</b> en taille économique.

## 📤 Argument de sortie

- sigma - valeurs singulières généralisées <b>sqrt(diag(C'\*C) ./ diag(S'\*S))</b> par ordre croissant.
- U, V - matrices unitaires.
- X - une matrice p x q, q étant le rang de <b>[A; B]</b>.
- C, S - matrices diagonales positives avec <b>C'\*C + S'\*S = eye(q)</b>.

## 📄 Description


<b>[U, V, X, C, S] = gsvd(A, B)</b> renvoie <b>A = U\*C\*X'</b> et <b>B = V\*S\*X'</b>. La diagonale de <b>C</b> croît et celle de <b>S</b> décroît. 

Quand <b>m < q</b>, les valeurs non nulles de <b>C</b> sont sur la diagonale qui commence à la colonne <b>q - m + 1</b> ; les valeurs de <b>S</b> sont toujours sur sa diagonale principale. 

<b>sigma = gsvd(A, B)</b> renvoie les valeurs singulières généralisées ; une valeur nulle de <b>S</b> donne <b>Inf</b>. 

La décomposition vient d'une factorisation QR avec pivotage des colonnes de <b>[A; B]</b>, qui fixe <b>q</b>, suivie d'une décomposition cosinus-sinus de son facteur orthogonal.

## 💡 Exemple



```matlab
A = [1 2; 3 4; 5 6; 7 8];
B = [1 0; 1 1];
sigma = gsvd(A, B)
[U, V, X, C, S] = gsvd(A, B);
norm(U * C * X' - A)
```


## 🔗 Voir aussi

[svd](../../linear_algebra/3_eigen_singular_values/svd.md), [eig](../../linear_algebra/3_eigen_singular_values/eig.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
