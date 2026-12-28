# asserts.match

Vérifie qu'un texte correspond à une expression régulière.

## 📝 Syntaxe

- asserts.match(text, pattern)
- [res, msg] = asserts.match(text, pattern)

## 📥 Argument d'entrée

- text - Vecteur de caractères ou scalaire string à tester.
- pattern - Motif d'expression régulière.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque pattern correspond à text. 

Les expressions régulières invalides levent immédiatement une erreur d'argument.

## 💡 Exemples

Regular expression match

```matlab
asserts.match('abc123', '^abc[0-9]+$');
```
Capture a missing match

```matlab
[res, msg] = asserts.match('abc', '[0-9]+');
```


## 🔗 Voir aussi

[asserts.matchesAll](../assert_functions/asserts.matchesAll.md), [asserts.matchesAny](../assert_functions/asserts.matchesAny.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
