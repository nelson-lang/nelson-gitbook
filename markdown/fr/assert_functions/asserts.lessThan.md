# asserts.lessThan

Vérifie que chaque valeur est strictement inférieure à une limite.

## 📝 Syntaxe

- asserts.lessThan(value, limit)
- [res, msg] = asserts.lessThan(value, limit)

## 📥 Argument d'entrée

- value - Scalaire ou tableau réel numérique ou logique.
- limit - Scalaire ou tableau réel numérique ou logique. L'expansion scalaire est supportée.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque value < limit pour chaque élément comparé. 

Les tableaux doivent avoir les mêmes dimensions sauf si une entrée est scalaire.

## 💡 Exemples

Scalar expansion

```matlab
asserts.lessThan([1 2], 3);
```
Capture a relation failure

```matlab
[res, msg] = asserts.lessThan([1 4], 3);
```


## 🔗 Voir aussi

[asserts.lessOrEqual](../assert_functions/asserts.lessOrEqual.md), [asserts.inRange](../assert_functions/asserts.inRange.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
