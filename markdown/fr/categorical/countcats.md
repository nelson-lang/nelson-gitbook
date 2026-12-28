# countcats

Compter les éléments catégoriels par catégorie.

## 📝 Syntaxe

- counts = countcats(A)
- counts = countcats(A, dim)

## 📥 Argument d'entrée

- A - Tableau catégoriel d'entrée.
- dim - Dimension de comptage. Les valeurs prises en charge sont <b>1</b> et <b>2</b>.

## 📤 Argument de sortie

- counts - Comptes dans l'ordre des catégories. Les éléments non définis ne sont pas comptes.

## 📄 Description


<b>countcats</b> compte le nombre d'éléments appartenant à chaque catégorie de <b>A</b>. 

Pour les matrices, <b>dim</b> indique si le comptage se fait par colonne ou par ligne.

## 💡 Exemples

Compter les éléments dans chaque catégorie.

```matlab
A = categorical({'red','blue','red',''}); counts = countcats(A)
```
Compter par ligne.

```matlab
A = categorical({'red','blue'; 'red','red'}); counts = countcats(A, 2)
```


## 🔗 Voir aussi

[categories](../categorical/categories.md), [histcounts](../categorical/histcounts.md), [isundefined](../categorical/isundefined.md), [summary](../data_analysis/summary.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
