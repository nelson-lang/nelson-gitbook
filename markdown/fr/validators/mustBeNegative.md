# mustBeNegative

Vérifie que la valeur est négative ou renvoie une erreur.

## 📝 Syntaxe

- mustBeNegative(var)
- mustBeNegative(var, argPosition)
- C++: void mustBeNegative(const ArrayOfVector& args, int argPosition)

## 📥 Argument d'entrée

- var - une variable : tous les types et classes pris en charge qui implémentent isnumeric, islogical, all, isreal et la méthode lt (<).
- argPosition - un entier positif : position de l'argument d'entrée.

## 📄 Description


<b>mustBeNegative</b> vérifie que la valeur est négative ou renvoie une erreur. 

La valeur est comparée à 0 par l'opérateur <b><</b> (<b>lt</b>) : tout type qui l'implémente est accepté (char, duration, ...), sans restriction numérique, logique ou réelle. Ajoutez <b>mustBeNumericOrLogical</b> et <b>mustBeReal</b> pour en garder une. Les valeurs vides sont acceptées.

## 💡 Exemple



```matlab
mustBeNegative(-1)
mustBeNegative(1)
```


## 🔗 Voir aussi

[mustBePositive](../validators/mustBePositive.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | tout type qui implémente la comparaison est accepté. |

<!--
## 👤 Auteur

Allan CORNET
-->
