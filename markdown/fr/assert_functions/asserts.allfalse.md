# asserts.allfalse

Vérifie que chaque entrée logique vaut false.

## 📝 Syntaxe

- asserts.allfalse(value)
- [res, msg] = asserts.allfalse(value)

## 📥 Argument d'entrée

- value - Scalaire ou tableau logique.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque chaque entrée logique vaut false. 

Les entrées non logiques levent immédiatement une erreur d'argument.

## 💡 Exemples

All false

```matlab
asserts.allfalse([false false]);
```
Capture a true entry

```matlab
[res, msg] = asserts.allfalse([false true]);
```


## 🔗 Voir aussi

[asserts.alltrue](../assert_functions/asserts.alltrue.md), [asserts.isfalse](../assert_functions/asserts.isfalse.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
