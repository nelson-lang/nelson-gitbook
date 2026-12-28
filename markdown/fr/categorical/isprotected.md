# isprotected

Déterminer si un tableau catégoriel est protégé.

## 📝 Syntaxe

- tf = isprotected(A)

## 📥 Argument d'entrée

- A - Valeur d'entrée.

## 📤 Argument de sortie

- tf - Scalaire logique qui vaut <b>true</b> pour les tableaux catégoriels protégés.

## 📄 Description


<b>isprotected</b> indique si un tableau catégoriel empêche l'ajout implicite de catégories pendant une affectation. 

Les tableaux catégoriels ordinaux sont automatiquement protégés.

## 💡 Exemple

Créer puis tester un tableau protège.

```matlab
A = categorical({'low','high'}, {'low','high'}, 'Protected', true); tf = isprotected(A)
```


## 🔗 Voir aussi

[categorical](../categorical/categorical.md), [isordinal](../categorical/isordinal.md), [addcats](../categorical/addcats.md), [setcats](../categorical/setcats.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
