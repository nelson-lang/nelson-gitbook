# mustBeNonnegative

Vérifie qu'une valeur est non négative, sinon émet une erreur.

## 📝 Syntaxe

- mustBeNonnegative(var)
- mustBeNonnegative(var, argPosition)
- C++: void mustBeNonnegative(const ArrayOfVector& args, int argPosition)

## 📥 Argument d'entrée

- var - une variable : tous les types et classes pris en charge qui implémentent isnumeric, islogical, all, isreal et la méthode ge (>=).
- argPosition - un entier positif : position de l'argument d'entrée.

## 📄 Description


<b>mustBeNonnegative</b> vérifie que la valeur est non négative ou renvoie une erreur. 

La valeur est comparée à 0 par l'opérateur <b>>=</b> (<b>ge</b>) : tout type qui l'implémente est accepté (char, duration, ...), sans restriction numérique, logique ou réelle. Ajoutez <b>mustBeNumericOrLogical</b> et <b>mustBeReal</b> pour en garder une. Les valeurs vides sont acceptées.

## 💡 Exemple



```matlab
mustBeNonnegative(1)
mustBeNonnegative(-1)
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
