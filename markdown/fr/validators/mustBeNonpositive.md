# mustBeNonpositive

Vérifie que la valeur est non positive ou renvoie une erreur.

## 📝 Syntaxe

- mustBeNonpositive(var)
- mustBeNonpositive(var, argPosition)
- C++: void mustBeNonpositive(const ArrayOfVector& args, int argPosition)

## 📥 Argument d'entrée

- var - une variable : tous les types et classes pris en charge qui implémentent isnumeric, islogical, all, isreal et la méthode le (<=).
- argPosition - un entier positif : position de l'argument d'entrée.

## 📄 Description


<b>mustBeNonpositive</b> vérifie que la valeur est non positive ou renvoie une erreur. 

La valeur est comparée à 0 par l'opérateur <b><=</b> (<b>le</b>) : tout type qui l'implémente est accepté (char, duration, ...), sans restriction numérique, logique ou réelle. Ajoutez <b>mustBeNumericOrLogical</b> et <b>mustBeReal</b> pour en garder une. Les valeurs vides sont acceptées.

## 💡 Exemple



```matlab
mustBeNonpositive(-1)
mustBeNonpositive(1)
```


## 🔗 Voir aussi

[mustBeNonnegative](../validators/mustBeNonnegative.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | tout type qui implémente la comparaison est accepté. |

<!--
## 👤 Auteur

Allan CORNET
-->
