# mustBeNonZero

Vérifie que la valeur n'est pas zéro.

## 📝 Syntaxe

- mustBeNonZero(var)
- mustBeNonZero(var, argPosition)
- mustBeNonzero(var)
- mustBeNonzero(var, argPosition)
- C++: void mustBeNonZero(const ArrayOfVector& args, int argPosition)

## 📥 Argument d'entrée

- var - une variable : tous les types et classes pris en charge qui implémentent eq, isnumeric et islogical.
- argPosition - un entier positif : position de l'argument d'entrée.

## 📄 Description


<b>mustBeNonZero</b> vérifie que la valeur n'est pas zéro ou renvoie une erreur. 

<b>mustBeNonzero</b> est une autre écriture de <b>mustBeNonZero</b> : les deux noms appellent la même fonction et provoquent la même erreur. 

La valeur est comparée à 0 par <b>==</b> : tout type qui l'implémente est accepté (char, duration, ...).

## 💡 Exemple



```matlab
mustBeNonZero(1)
mustBeNonZero([])
mustBeNonZero(NaN)
mustBeNonZero(0)

```


## 🔗 Voir aussi

[isempty](../types/isempty.md), [eq](../operators/eq.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | ajout de l'écriture mustBeNonzero en minuscules |
| 2.0.0   | tout type qui implémente == est accepté. |

<!--
## 👤 Auteur

Allan CORNET
-->
