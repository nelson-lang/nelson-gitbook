# asserts.real

Vérifie qu'une valeur est réelle.

## 📝 Syntaxe

- asserts.real(value)
- [res, msg] = asserts.real(value)

## 📥 Argument d'entrée

- value - Valeur à tester.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque value n'a pas de partie complexe. 

Les diagnostics incluent la classe et les dimensions calculées.

## 💡 Exemples

Real value

```matlab
asserts.real([1 2]);
```
Capture a complex value

```matlab
[res, msg] = asserts.real(1 + i);
```


## 🔗 Voir aussi

[asserts.finite](../assert_functions/asserts.finite.md), [asserts.nonNan](../assert_functions/asserts.nonNan.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
