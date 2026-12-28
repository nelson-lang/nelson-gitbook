# asserts.isequal

Vérifie que les valeurs calculée et attendue sont égales.

## 📝 Syntaxe

- asserts.isequal(computed, expected)
- asserts.isequal(computed, expected, message)
- [res, msg] = asserts.isequal(computed, expected)

## 📥 Argument d'entrée

- computed - Valeur calculée.
- expected - Valeur attendue.
- message - Message d'échec personnalisé optionnel.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


Forme méthode de assert\_isequal. 

Les diagnostics d'échec incluent classe, dimensions et, pour les tableaux denses numériques ou logiques de même taille, le premier index différent.

## 💡 Exemples

Equal arrays

```matlab
asserts.isequal([1 2], [1 2]);
```
Capture a diagnostic

```matlab
[res, msg] = asserts.isequal([1 2], [1 3]);
```


## 🔗 Voir aussi

[assert_isapprox](../assert_functions/assert_isapprox.md), [asserts.notEqual](../assert_functions/asserts.notEqual.md), [asserts.diff](../assert_functions/asserts.diff.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
