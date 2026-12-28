# asserts.scalar

Vérifie qu'une valeur est scalaire.

## 📝 Syntaxe

- asserts.scalar(value)
- [res, msg] = asserts.scalar(value)

## 📥 Argument d'entrée

- value - Valeur à tester.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque value est scalaire. 

Les diagnostics incluent les dimensions calculées.

## 💡 Exemples

Scalar value

```matlab
asserts.scalar(1);
```
Capture a non-scalar value

```matlab
[res, msg] = asserts.scalar([1 2]);
```


## 🔗 Voir aussi

[asserts.vector](../assert_functions/asserts.vector.md), [asserts.matrix](../assert_functions/asserts.matrix.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
