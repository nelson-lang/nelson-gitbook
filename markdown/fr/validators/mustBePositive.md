# mustBePositive

Vérifie que la valeur est positive ou renvoie une erreur.

## 📝 Syntaxe

- mustBePositive(var)
- mustBePositive(var, argPosition)
- C++: void mustBePositive(const ArrayOfVector& args, int argPosition)

## 📥 Argument d'entrée

- var - a variable: all supported types and classes that implement isnumeric, islogical, all, isreal, and gt methods.
- argPosition - a positive integer value: Position of input argument.

## 📄 Description


<b>mustBePositive</b> vérifie que la valeur est positive ou renvoie une erreur. 

La valeur est comparée à 0 par l'opérateur <b>></b> (<b>gt</b>) : tout type qui l'implémente est accepté (char, duration, ...), sans restriction numérique, logique ou réelle. Ajoutez <b>mustBeNumericOrLogical</b> et <b>mustBeReal</b> pour en garder une. Les valeurs vides sont acceptées.

## 💡 Exemple



```matlab
mustBePositive(1)
mustBePositive(-1)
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
