# asserts.endsWith

Vérifie qu'un texte se termine par un suffixe.

## 📝 Syntaxe

- asserts.endsWith(text, suffix)
- [res, msg] = asserts.endsWith(text, suffix)

## 📥 Argument d'entrée

- text - Vecteur de caractères ou scalaire string à tester.
- suffix - Suffixe attendu.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque text se termine par suffix. 

Avec sorties, un suffixe manquant est retourné comme échec d'assertion.

## 💡 Exemples

Expected suffix

```matlab
asserts.endsWith('Nelson language', 'language');
```
Capture a suffix failure

```matlab
[res, msg] = asserts.endsWith('Nelson language', 'Nelson');
```


## 🔗 Voir aussi

[asserts.startsWith](../assert_functions/asserts.startsWith.md), [asserts.contains](../assert_functions/asserts.contains.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
