# ordeig

Valeurs propres d'une matrice sous forme de Schur.

## 📝 Syntaxe

- E = ordeig(T)
- E = ordeig(AA, BB)

## 📥 Argument d'entrée

- T - matrice sous forme de Schur.
- AA, BB - matrices sous forme de Schur généralisée.

## 📤 Argument de sortie

- E - vecteur colonne des valeurs propres, dans leur ordre sur la diagonale.

## 📄 Description


<b>ordeig</b> renvoie les valeurs propres dans l'ordre des blocs diagonaux, comme l'attendent <b>ordschur</b> et <b>ordqz</b>.

## 💡 Exemple



```matlab
T = schur([1 2; 3 4]);
ordeig(T)
```


## 🔗 Voir aussi

[schur](../../linear_algebra/3_eigen_singular_values/schur.md), [qz](../../linear_algebra/3_eigen_singular_values/qz.md), [ordschur](../../linear_algebra/3_eigen_singular_values/ordschur.md), [ordqz](../../linear_algebra/3_eigen_singular_values/ordqz.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
