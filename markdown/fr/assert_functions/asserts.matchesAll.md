# asserts.matchesAll

Vérifie qu'un texte correspond à toutes les expressions régulières.

## 📝 Syntaxe

- asserts.matchesAll(text, patterns)
- [res, msg] = asserts.matchesAll(text, patterns)

## 📥 Argument d'entrée

- text - Vecteur de caractères ou scalaire string à tester.
- patterns - Motifs d'expressions régulières. Chaque motif doit correspondre.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque chaque expression régulière correspond à text. 

Les expressions régulières invalides levent immédiatement une erreur d'argument.

## 💡 Exemples

All expressions match

```matlab
asserts.matchesAll('abc123', {'^abc', '[0-9]+$'});
```
Capture a missing match

```matlab
[res, msg] = asserts.matchesAll('abc123', {'^abc', '^xyz'});
```


## 🔗 Voir aussi

[asserts.matchesAny](../assert_functions/asserts.matchesAny.md), [asserts.match](../assert_functions/asserts.match.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
