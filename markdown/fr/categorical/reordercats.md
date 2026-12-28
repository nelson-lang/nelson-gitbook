# reordercats

Reordonner les catégories d'un tableau catégoriel.

## 📝 Syntaxe

- B = reordercats(A)
- B = reordercats(A, newOrder)

## 📥 Argument d'entrée

- A - Tableau catégoriel d'entrée.
- newOrder - Nouvel ordre des catégories, spécifié par noms ou par positions numériques.

## 📤 Argument de sortie

- B - Tableau catégoriel avec les mêmes valeurs affichées que <b>A</b> et une liste de catégories réordonnée.

## 📄 Description


<b>reordercats</b> modifie l'ordre des catégories. Si <b>newOrder</b> est omis, les catégories sont triées par nom. 

Pour les tableaux ordinaux, le nouvel ordre modifie les comparaisons et l'ordre de tri.

## 💡 Exemples

Spécifier un nouvel ordre.

```matlab
A = categorical({'red','blue'}, {'red','blue'}); B = reordercats(A, {'blue','red'}); categories(B)
```
Trier les catégories par nom.

```matlab
A = categorical({'plane','car','train'}); B = reordercats(A); categories(B)
```


## 🔗 Voir aussi

[categories](../categorical/categories.md), [renamecats](../categorical/renamecats.md), [isordinal](../categorical/isordinal.md), [sort](../data_analysis/sort.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
