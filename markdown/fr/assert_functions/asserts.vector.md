# asserts.vector

Vérifie qu'une valeur est un vecteur.

## 📝 Syntaxe

- asserts.vector(value)
- [res, msg] = asserts.vector(value)

## 📥 Argument d'entrée

- value - Valeur à tester.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque value est un vecteur ligne ou colonne. 

Les diagnostics incluent les dimensions calculées.

## 💡 Exemples

Vector value

```matlab
asserts.vector([1 2]);
```
Capture a matrix value

```matlab
[res, msg] = asserts.vector(ones(2, 2));
```


## 🔗 Voir aussi

[asserts.rowVector](../assert_functions/asserts.rowVector.md), [asserts.columnVector](../assert_functions/asserts.columnVector.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
