# colperm

Permutation de colonnes triée par nombre de non-zéros.

## 📝 Syntaxe

- p = colperm(S)

## 📥 Argument d'entrée

- S - une matrice creuse ou pleine.

## 📤 Argument de sortie

- p - une permutation en vecteur ligne.

## 📄 Description


<b>p = colperm(S)</b> ordonne les colonnes de <b>S</b> par nombre croissant de valeurs non nulles ; les colonnes de même nombre gardent leur ordre. <b>S(:, p)</b> crée souvent moins de remplissage dans les factorisations.

## 💡 Exemple



```matlab
S = sparse([1 0 1; 1 1 1; 0 0 1; 1 0 0]);
p = colperm(S)
```


## 🔗 Voir aussi

[symrcm](../sparse/symrcm.md), [nnz](../sparse/nnz.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
