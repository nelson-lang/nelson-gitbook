# asserts.rowVector

Vérifie qu'une valeur est un vecteur ligne.

## 📝 Syntaxe

- asserts.rowVector(value)
- [res, msg] = asserts.rowVector(value)

## 📥 Argument d'entrée

- value - Valeur à tester.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque value a la forme d'un vecteur ligne. 

Les diagnostics indiquent la classe et les dimensions calculées.

## 💡 Exemples

Row vector

```matlab
asserts.rowVector([1 2]);
```
Capture a shape failure

```matlab
[res, msg] = asserts.rowVector([1; 2]);
```


## 🔗 Voir aussi

[asserts.columnVector](../assert_functions/asserts.columnVector.md), [asserts.vector](../assert_functions/asserts.vector.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
