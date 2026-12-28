# spfun

Applique une fonction aux éléments non nuls d'une matrice sparse.

## 📝 Syntaxe

- R = spfun(fun, S)

## 📥 Argument d'entrée

- fun - un handle de fonction applique au vecteur des valeurs non nulles.
- S - une matrice sparse. Une matrice pleine est d'abord convertie en sparse.

## 📤 Argument de sortie

- R - une matrice sparse de même taille et de mêmes positions non nulles que <b>S</b>, dont les valeurs sont <b>fun</b> appliquée aux valeurs non nulles de <b>S</b>.

## 📄 Description


<b>spfun</b> évalue <b>fun</b> uniquement sur les éléments non nuls de <b>S</b>, ce qui évite d'appliquer la fonction aux nombreux zéros stockés et préserve la structure sparse. 

Le handle de fonction doit accepter et retourner un vecteur colonne de même longueur. Toute valeur nulle produite est retirée du résultat sparse.

## 💡 Exemples



```matlab
S = sparse([2 0 -3; 0 4 0]);
R = spfun(@(x) x .* 10, S)

```


```matlab
S = sparse([2 0; 0 4]);
R = spfun(@(x) 1 ./ x, S)

```


## 🔗 Voir aussi

[spones](../sparse/spones.md), [nonzeros](../sparse/nonzeros.md), [find](../elementary_functions/7_indexing_dimensions/find.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
