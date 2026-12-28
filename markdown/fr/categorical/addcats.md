# addcats

Ajouter des catégories a un tableau catégoriel.

## 📝 Syntaxe

- B = addcats(A, names)
- B = addcats(A, names, 'Before', anchor)
- B = addcats(A, names, 'After', anchor)

## 📥 Argument d'entrée

- A - Tableau catégoriel d'entrée.
- names - Nom ou liste de noms de catégories à ajouter. Les noms déjà présents sont ignorés.
- anchor - Catégorie existante utilisée comme point d'insertion avec <b>Before</b> ou <b>After</b>.

## 📤 Argument de sortie

- B - Tableau catégoriel avec les mêmes valeurs que <b>A</b> et une liste de catégories mise à jour.

## 📄 Description


<b>addcats</b> ajoute des catégories sans modifier les éléments stockés. 

Pour un tableau catégoriel ordinal, la position doit être précisée car l'ordre des catégories définit les comparaisons.

## 💡 Exemples

Ajouter une catégorie à la fin.

```matlab
A = categorical({'red','blue'}); B = addcats(A, 'green'); categories(B)
```
Insérer une catégorie avant une catégorie existante.

```matlab
A = categorical({'low','high'}, {'low','high'}, 'Ordinal', true); B = addcats(A, 'mid', 'Before', 'high'); categories(B)
```


## 🔗 Voir aussi

[categorical](../categorical/categorical.md), [categories](../categorical/categories.md), [removecats](../categorical/removecats.md), [mergecats](../categorical/mergecats.md), [reordercats](../categorical/reordercats.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
