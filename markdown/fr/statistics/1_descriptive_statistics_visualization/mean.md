# mean

Moyenne des éléments d'un tableau.

## 📝 Syntaxe

- R = mean(M)
- R = mean(M, d)
- R = mean(M, 'all')
- R = mean(M, d, t)
- R = mean(M, 'all', t)
- R = mean(M, d, t, f)
- R = mean(M, 'all', t, f)
- R = mean(M, vecdim, t, f)

## 📥 Argument d'entrée

- M - un tableau de double, single, entiers, ...
- d - dimension le long de laquelle opérer : scalaire entier positif.
- vecdim - vecteur d'entiers positifs : dimensions selon lesquelles opérer.
- t - une chaîne : 'default', 'double' ou 'native'.
- f - une chaîne : 'includenan' ou 'omitnan'.

## 📤 Argument de sortie

- R - Moyenne des éléments du tableau.

## 📄 Description


<b>R = mean(M)</b> renvoie la moyenne (valeur moyenne) des éléments du tableau M. 

La moyenne arithmétique d'un ensemble de valeurs 
$$x_1, x_2, \ldots, x_n$$
 

est définie comme : 
$$\bar{x} = \frac{1}{n} \sum_{i=1}^{n} x_i$$
 

où 
$$n$$
 

est le nombre d'éléments. 

<b>R = mean(M, vecdim)</b> calcule la moyenne sur toutes les dimensions listées dans vecdim : chaque résultat est la somme des éléments sélectionnés divisée par leur nombre. Avec <b>'omitnan'</b>, les NaN sont exclus des deux. Avec <b>'native'</b>, la moyenne d'entiers est calculée en double puis arrondie une seule fois dans la classe de M. 

Pour un M logique, <b>'native'</b> utilise la somme logique, qui sature à true : le résultat est double, 1/n si au moins un élément sélectionné est vrai et 0 sinon (par exemple, <b>mean(logical([1 0 1 1]), 'native')</b> vaut 0.25). <b>'default'</b> et <b>'double'</b> renvoient la vraie moyenne.

## Fonction(s) utilisée(s)


    median
    mode
    std
    var
  

## 💡 Exemple



```matlab
M = uint8([10:30:70;20:30:80;30:30:90]);
R = mean(M, 'native')
```


## 🔗 Voir aussi

[sum](../../data_analysis/sum.md), [prod](../../data_analysis/prod.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
