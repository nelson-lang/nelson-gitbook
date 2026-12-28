# pagemldivide

Division matricielle à gauche page par page.

## 📝 Syntaxe

- X = pagemldivide(A, B)
- [X, rcondA] = pagemldivide(A, B)

## 📥 Argument d'entrée

- A - un tableau N-D single ou double : chaque page <b>A(:,:,i)</b> est une matrice.
- B - un tableau N-D single ou double avec autant de lignes que <b>A</b>.

## 📤 Argument de sortie

- X - le tableau des solutions : <b>X(:,:,i) = A(:,:,i) \\ B(:,:,i)</b>.
- rcondA - un tableau 1 x 1 x pages des estimations du conditionnement réciproque des pages de <b>A</b>.

## 📄 Description


<b>X = pagemldivide(A, B)</b> résout <b>A(:,:,i) \* X(:,:,i) = B(:,:,i)</b> pour chaque page. Les pages carrées sont résolues directement et les pages rectangulaires au sens des moindres carrés, comme <b>mldivide</b>. 

Les dimensions au-delà de la deuxième doivent être égales ou valoir 1 : une dimension de taille 1 est répétée pour correspondre à l'autre entrée. 

Aucun avertissement n'est affiché pour les pages mal conditionnées : demandez <b>rcondA</b> pour les contrôler. Pour une page rectangulaire, c'est l'estimation de son facteur triangulaire QR.

## 💡 Exemple



```matlab
A = cat(3, [4 1; 2 3], [2 0; 1 5]);
B = cat(3, [1; 2], [3; 4]);
X = pagemldivide(A, B)
```


## 🔗 Voir aussi

[pagemrdivide](../../linear_algebra/4_matrix_functions/pagemrdivide.md), [pagemtimes](../../linear_algebra/4_matrix_functions/pagemtimes.md), [pageinv](../../linear_algebra/4_matrix_functions/pageinv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
