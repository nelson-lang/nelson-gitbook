# setcats

Définir la liste des catégories d'un tableau catégoriel.

## 📝 Syntaxe

- B = setcats(A, newCategories)

## 📥 Argument d'entrée

- A - Tableau catégoriel d'entrée.
- newCategories - Liste complète de remplacement des catégories.

## 📤 Argument de sortie

- B - Tableau catégoriel utilisant exactement les catégories listées dans <b>newCategories</b>.

## 📄 Description


<b>setcats</b> remplace la liste des catégories d'un tableau catégoriel. 

Les éléments dont l'ancienne catégorie n'est pas présenté dans <b>newCategories</b> deviennent non définis. Les nouvelles catégories absentes auparavant sont ajoutées comme catégories inutilisées.

## 💡 Exemples

Conserver seulement certaines catégories.

```matlab
A = categorical({'red','blue','green'}); B = setcats(A, {'red','blue'}); isundefined(B)
```
Ajouter une catégorie inutilisée avec une liste complète.

```matlab
A = categorical({'red','blue'}); B = setcats(A, {'red','blue','green'}); categories(B)
```


## 🔗 Voir aussi

[addcats](../categorical/addcats.md), [removecats](../categorical/removecats.md), [isundefined](../categorical/isundefined.md), [categories](../categorical/categories.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
