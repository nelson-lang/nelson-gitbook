# isundefined

Trouver les éléments catégoriels non définis.

## 📝 Syntaxe

- tf = isundefined(A)

## 📥 Argument d'entrée

- A - Tableau d'entrée.

## 📤 Argument de sortie

- tf - Tableau logique de même taille que <b>A</b>.

## 📄 Description


<b>isundefined</b> retourne <b>true</b> pour les éléments catégoriels qui n'appartiennent à aucune catégorie. 

Pour une entrée non catégorielle, le résultat est un tableau logique de valeurs <b>false</b>.

## 💡 Exemple

Localiser les valeurs catégorielles non définies.

```matlab
A = categorical({'red','','blue'}); tf = isundefined(A)
```


## 🔗 Voir aussi

[categorical](../categorical/categorical.md), [categories](../categorical/categories.md), [setcats](../categorical/setcats.md), [countcats](../categorical/countcats.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
