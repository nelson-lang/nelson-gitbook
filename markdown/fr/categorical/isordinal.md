# isordinal

Déterminer si un tableau catégoriel est ordinal.

## 📝 Syntaxe

- tf = isordinal(A)

## 📥 Argument d'entrée

- A - Valeur d'entrée.

## 📤 Argument de sortie

- tf - Scalaire logique qui vaut <b>true</b> pour les tableaux catégoriels ordinaux.

## 📄 Description


<b>isordinal</b> retourne <b>true</b> lorsque <b>A</b> est catégoriel et que l'ordre des catégories est significatif. 

Les tableaux ordinaux prennent en charge les comparaisons relationnelles basées sur l'ordre des catégories.

## 💡 Exemple

Créer puis tester un tableau ordinal.

```matlab
A = categorical({'low','high'}, {'low','high'}, 'Ordinal', true); tf = isordinal(A)
```


## 🔗 Voir aussi

[categorical](../categorical/categorical.md), [isprotected](../categorical/isprotected.md), [reordercats](../categorical/reordercats.md), [categories](../categorical/categories.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
