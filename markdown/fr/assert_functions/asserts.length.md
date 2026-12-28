# asserts.length

Vérifie la longueur d'une valeur.

## 📝 Syntaxe

- asserts.length(value, n)
- [res, msg] = asserts.length(value, n)

## 📥 Argument d'entrée

- value - Valeur à tester.
- n - Longueur attendue, scalaire entier fini non négatif.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque la plus grande dimension de value est égale à n. 

Un n invalide lève immédiatement une erreur d'argument.

## 💡 Exemples

Length three

```matlab
asserts.length(ones(2, 3), 3);
```
Capture a length failure

```matlab
[res, msg] = asserts.length(ones(2, 3), 2);
```


## 🔗 Voir aussi

[asserts.numel](../assert_functions/asserts.numel.md), [asserts.size](../assert_functions/asserts.size.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
