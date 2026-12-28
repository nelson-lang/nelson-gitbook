# allunique

Teste si toutes les valeurs sont distinctes.

## 📝 Syntaxe

- tf = allunique(A)
- tf = allunique(A, 'rows')

## 📥 Argument d'entrée

- A - un tableau, un tableau de cellules de vecteurs de caractères ou un tableau de chaînes.
- 'rows' - compare les lignes au lieu des éléments.

## 📤 Argument de sortie

- tf - un scalaire logique : <b>true</b> si aucune valeur (ou ligne) n'apparaît deux fois.

## 📄 Description


<b>tf = allunique(A)</b> renvoie <b>true</b> si tous les éléments de <b>A</b> sont distincts. Les valeurs <b>NaN</b> sont toutes distinctes et un tableau vide donné <b>true</b>. 

<b>tf = allunique(A, 'rows')</b> compare les lignes de <b>A</b>.

## 💡 Exemple



```matlab
allunique([1 2 3])
allunique([1 2 2])
```


## 🔗 Voir aussi

[numunique](../data_analysis/numunique.md), [unique](../data_analysis/unique.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
