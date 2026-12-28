# mustBeInteger

Vérifie que la valeur est entière ou renvoie une erreur.

## 📝 Syntaxe

- mustBeInteger(var)
- mustBeInteger(var, argPosition)
- C++: void mustBeInteger(const ArrayOfVector& args, int argPosition)

## 📥 Argument d'entrée

- var - une variable : tous les types et classes pris en charge qui implémentent isnumeric, islogical, all, isreal, eq et floor.
- argPosition - un entier positif : position de l'argument d'entrée.

## 📄 Description


<b>mustBeInteger</b> vérifie que la valeur est entière ou renvoie une erreur. 

Le contrôle utilisé <b>isfinite</b>, <b>floor</b> et <b>==</b> : tout type qui les implémente est accepté (char, duration, ...), sans restriction numérique, logique ou réelle. Les valeurs vides sont acceptées.

## 💡 Exemple



```matlab
mustBeInteger(-1)
mustBeInteger(Inf)
```


## 🔗 Voir aussi

[mustBeNumeric](../validators/mustBeNumeric.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | tout type qui implémente isfinite, floor et == est accepté. |

<!--
## 👤 Auteur

Allan CORNET
-->
