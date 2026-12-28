# histcounts

Compter les valeurs catégorielles pour des resumes de type histogramme.

## 📝 Syntaxe

- counts = histcounts(A)

## 📥 Argument d'entrée

- A - Tableau catégoriel d'entrée.

## 📤 Argument de sortie

- counts - Comptes pour chaque catégorie, dans l'ordre des catégories.

## 📄 Description


<b>histcounts</b> retourne les comptes de catégories d'un tableau catégoriel. 

Le résultat est équivalent à <b>countcats(A)</b>; les éléments non définis sont ignorés.

## 💡 Exemple

Compter les valeurs de chaque catégorie.

```matlab
A = categorical({'red','blue','red'}); counts = histcounts(A)
```


## 🔗 Voir aussi

[countcats](../categorical/countcats.md), [categories](../categorical/categories.md), [isundefined](../categorical/isundefined.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
