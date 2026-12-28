# asserts.startsWith

Vérifie qu'un texte commence par un préfixe.

## 📝 Syntaxe

- asserts.startsWith(text, prefix)
- [res, msg] = asserts.startsWith(text, prefix)

## 📥 Argument d'entrée

- text - Vecteur de caractères ou scalaire string à tester.
- prefix - Préfixe attendu.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque text commence par prefix. 

Avec sorties, un préfixe manquant est retourné comme échec d'assertion.

## 💡 Exemples

Expected prefix

```matlab
asserts.startsWith('Nelson language', 'Nelson');
```
Capture a prefix failure

```matlab
[res, msg] = asserts.startsWith('Nelson language', 'language');
```


## 🔗 Voir aussi

[asserts.endsWith](../assert_functions/asserts.endsWith.md), [asserts.contains](../assert_functions/asserts.contains.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
