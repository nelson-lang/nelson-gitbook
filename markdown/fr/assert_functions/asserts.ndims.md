# asserts.ndims

Vérifie le nombre de dimensions.

## 📝 Syntaxe

- asserts.ndims(value, n)
- [res, msg] = asserts.ndims(value, n)

## 📥 Argument d'entrée

- value - Valeur à tester.
- n - Nombre de dimensions attendu, scalaire entier fini non négatif.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque ndims(value) est égal à n. 

Un n invalide lève immédiatement une erreur d'argument.

## 💡 Exemples

Two dimensions

```matlab
asserts.ndims(ones(2, 3), 2);
```
Capture a dimension failure

```matlab
[res, msg] = asserts.ndims(ones(2, 3, 2), 2);
```


## 🔗 Voir aussi

[asserts.size](../assert_functions/asserts.size.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
