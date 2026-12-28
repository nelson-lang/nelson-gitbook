# numunique

Nombre de valeurs distinctes.

## 📝 Syntaxe

- n = numunique(A)
- n = numunique(A, 'rows')

## 📥 Argument d'entrée

- A - un tableau, un tableau de cellules de vecteurs de caractères ou un tableau de chaînes.
- 'rows' - compte les lignes distinctes au lieu des éléments distincts.

## 📤 Argument de sortie

- n - un scalaire double : le nombre de valeurs (ou de lignes) distinctes.

## 📄 Description


<b>n = numunique(A)</b> renvoie le nombre d'éléments distincts de <b>A</b>. Chaque valeur <b>NaN</b> compte comme distincte. 

<b>n = numunique(A, 'rows')</b> renvoie le nombre de lignes distinctes de <b>A</b>.

## 💡 Exemple



```matlab
numunique([1 2 2 NaN NaN])
numunique([1 2; 1 2], 'rows')
```


## 🔗 Voir aussi

[allunique](../data_analysis/allunique.md), [unique](../data_analysis/unique.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
