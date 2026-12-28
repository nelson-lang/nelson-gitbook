# prod

Produit des éléments d'un tableau.

## 📝 Syntaxe

- R = prod(M)
- R = prod(M, d)
- R = prod(M, d)
- R = prod(M, d, t)
- R = prod(M, d, t, f)

## 📥 Argument d'entrée

- M - un tableau de double, single, entiers, ...
- d - dimension le long de laquelle opérer : entier positif scalaire.
- t - une chaîne : 'default', 'double' ou 'native'.
- f - une chaîne : 'includenan' ou 'omitnan'.

## 📤 Argument de sortie

- R - Produit des éléments du tableau.

## 📄 Description


<b>R = prod(M)</b> renvoie le produit des éléments du tableau M. 

Avec <b>'native'</b>, les entiers sont multipliés dans leur propre classe, dans l'ordre des indices, et chaque produit partiel est saturé à l'intervalle de cette classe : <b>prod(int8([100 2 -1]), 'native')</b> renvoie -127.

## 💡 Exemple



```matlab
M = uint8([10:30:70;20:30:80;30:30:90]);
R = prod(M, 'native')
```


## 🔗 Voir aussi

[ndims](../elementary_functions/7_indexing_dimensions/ndims.md), [sum](../data_analysis/sum.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
