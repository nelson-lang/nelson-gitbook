# asserts.contains

Vérifie qu'un texte contient un motif.

## 📝 Syntaxe

- asserts.contains(text, pattern)
- [res, msg] = asserts.contains(text, pattern)

## 📥 Argument d'entrée

- text - Vecteur de caractères ou scalaire string à tester.
- pattern - Motif texte attendu.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque pattern est trouvé dans text. 

Utiliser asserts.containsAll ou asserts.containsAny pour une liste de motifs.

## 💡 Exemples

Pattern present

```matlab
asserts.contains('Nelson language', 'language');
```
Capture a missing pattern

```matlab
[res, msg] = asserts.contains('Nelson language', 'toolbox');
```


## 🔗 Voir aussi

[asserts.containsAll](../assert_functions/asserts.containsAll.md), [asserts.containsAny](../assert_functions/asserts.containsAny.md), [asserts.match](../assert_functions/asserts.match.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
