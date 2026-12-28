# asserts.finite

Vérifie que chaque entrée numérique est finie.

## 📝 Syntaxe

- asserts.finite(value)
- [res, msg] = asserts.finite(value)

## 📥 Argument d'entrée

- value - Scalaire ou tableau numérique ou logique.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque chaque entrée est finie. 

NaN, Inf et -Inf font échouer cette assertion.

## 💡 Exemples

Finite values

```matlab
asserts.finite([1 2 3]);
```
Capture an infinite value

```matlab
[res, msg] = asserts.finite([1 Inf]);
```


## 🔗 Voir aussi

[asserts.nonNan](../assert_functions/asserts.nonNan.md), [asserts.real](../assert_functions/asserts.real.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
