# asserts.containsAll

Vérifie qu'un texte contient tous les motifs attendus.

## 📝 Syntaxe

- asserts.containsAll(text, patterns)
- [res, msg] = asserts.containsAll(text, patterns)

## 📥 Argument d'entrée

- text - Vecteur de caractères ou scalaire string à tester.
- patterns - Vecteur de caractères, scalaire string, tableau de strings ou cellule de vecteurs de caractères. Chaque motif doit être present.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque chaque motif est trouvé dans text. 

Utiliser asserts.containsAny lorsqu'un seul motif correspondant suffit.

## 💡 Exemples

All patterns present

```matlab
asserts.containsAll('Nelson language', {'Nelson', 'language'});
```
Capture a missing pattern

```matlab
[res, msg] = asserts.containsAll('Nelson language', {'Nelson', 'toolbox'});
```


## 🔗 Voir aussi

[asserts.containsAny](../assert_functions/asserts.containsAny.md), [asserts.contains](../assert_functions/asserts.contains.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
