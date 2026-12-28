# iscategory

Déterminer si des noms sont des catégories.

## 📝 Syntaxe

- tf = iscategory(A, names)

## 📥 Argument d'entrée

- A - Tableau catégoriel d'entrée.
- names - Nom de catégorie, tableau de strings, tableau de cellules de chaînes de caractères ou pattern à tester.

## 📤 Argument de sortie

- tf - Résultat logique de même taille que <b>names</b>, sauf pour un pattern ou le résultat est scalaire.

## 📄 Description


<b>iscategory</b> teste si les noms demandes sont présents dans la liste des catégories de <b>A</b>. 

Les éléments non définis ne créent pas de catégorie.

## 💡 Exemple

Tester plusieurs noms de catégories.

```matlab
A = categorical({'red','blue'}); tf = iscategory(A, {'red','green'})
```


## 🔗 Voir aussi

[categories](../categorical/categories.md), [addcats](../categorical/addcats.md), [removecats](../categorical/removecats.md), [isundefined](../categorical/isundefined.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
