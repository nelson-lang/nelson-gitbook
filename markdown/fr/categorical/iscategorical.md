# iscategorical

Déterminer si un tableau est catégoriel.

## 📝 Syntaxe

- tf = iscategorical(A)

## 📥 Argument d'entrée

- A - Valeur d'entrée.

## 📤 Argument de sortie

- tf - Scalaire logique qui vaut <b>true</b> lorsque <b>A</b> est un tableau catégoriel.

## 📄 Description


<b>iscategorical</b> vérifie le type de stockage de son entrée sans la modifier.

## 💡 Exemple

Tester un tableau catégoriel.

```matlab
A = categorical({'red','blue'}); tf = iscategorical(A)
```


## 🔗 Voir aussi

[categorical](../categorical/categorical.md), [isordinal](../categorical/isordinal.md), [isprotected](../categorical/isprotected.md), [isundefined](../categorical/isundefined.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
