# mergecats

Fusionner des catégories dans un tableau catégoriel.

## 📝 Syntaxe

- B = mergecats(A, oldCategories)
- B = mergecats(A, oldCategories, newCategory)

## 📥 Argument d'entrée

- A - Tableau catégoriel d'entrée.
- oldCategories - Catégories dont les éléments sont fusionnes.
- newCategory - Nom de la catégorie fusionnée. Si omis, la première catégorie de <b>oldCategories</b> est conservée.

## 📤 Argument de sortie

- B - Tableau catégoriel avec les codes de catégories fusionnes.

## 📄 Description


<b>mergecats</b> remplace plusieurs catégories par une seule catégorie et réaffecte tous les éléments correspondants. 

Les catégories non listées dans <b>oldCategories</b> conservent leurs valeurs et leur ordre relatif.

## 💡 Exemple

Fusionner plusieurs catégories en une catégorie.

```matlab
A = categorical({'red','blue','green'}); B = mergecats(A, {'blue','green'}, 'other'); categories(B)
```


## 🔗 Voir aussi

[addcats](../categorical/addcats.md), [removecats](../categorical/removecats.md), [renamecats](../categorical/renamecats.md), [setcats](../categorical/setcats.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
