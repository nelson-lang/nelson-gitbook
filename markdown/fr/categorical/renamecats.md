# renamecats

Renommer les catégories d'un tableau catégoriel.

## 📝 Syntaxe

- B = renamecats(A, newNames)
- B = renamecats(A, oldNames, newNames)

## 📥 Argument d'entrée

- A - Tableau catégoriel d'entrée.
- oldNames - Noms de catégories existantes a renommer.
- newNames - Nouveaux noms. Avec deux entrées, il faut fournir un nom pour chaque catégorie.

## 📤 Argument de sortie

- B - Tableau catégoriel dont les noms de catégories ont été modifiés sans changer les codes.

## 📄 Description


<b>renamecats</b> modifie les libellés de catégories tout en conservant les éléments dans leurs catégories. 

Les nouveaux noms doivent être validés et uniques après l'opération.

## 💡 Exemples

Renommer une catégorie.

```matlab
A = categorical({'red','blue'}); B = renamecats(A, 'red', 'rouge'); categories(B)
```
Renommer toutes les catégories.

```matlab
A = categorical({'red','blue'}); B = renamecats(A, {'bleu','rouge'}); categories(B)
```


## 🔗 Voir aussi

[categories](../categorical/categories.md), [reordercats](../categorical/reordercats.md), [mergecats](../categorical/mergecats.md), [setcats](../categorical/setcats.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
