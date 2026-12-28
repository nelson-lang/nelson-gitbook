# asserts.columns

Vérifie le nombre de colonnes.

## 📝 Syntaxe

- asserts.columns(value, n)
- [res, msg] = asserts.columns(value, n)

## 📥 Argument d'entrée

- value - Valeur à tester.
- n - Nombre de colonnes attendu, scalaire entier fini non négatif.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque size(value, 2) est égal à n. 

Un n invalide lève immédiatement une erreur d'argument.

## 💡 Exemples

Three columns

```matlab
asserts.columns(ones(2, 3), 3);
```
Capture a column-count failure

```matlab
[res, msg] = asserts.columns(ones(2, 3), 2);
```


## 🔗 Voir aussi

[asserts.rows](../assert_functions/asserts.rows.md), [asserts.size](../assert_functions/asserts.size.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
