# asserts.nonNan

Vérifie qu'aucune entrée numérique ne vaut NaN.

## 📝 Syntaxe

- asserts.nonNan(value)
- [res, msg] = asserts.nonNan(value)

## 📥 Argument d'entrée

- value - Scalaire ou tableau numérique ou logique.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsqu'aucune entrée ne vaut NaN. 

Les valeurs infinies sont autorisées par cette assertion.

## 💡 Exemples

No NaN values

```matlab
asserts.nonNan([1 Inf]);
```
Capture a NaN value

```matlab
[res, msg] = asserts.nonNan([1 NaN]);
```


## 🔗 Voir aussi

[asserts.finite](../assert_functions/asserts.finite.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
