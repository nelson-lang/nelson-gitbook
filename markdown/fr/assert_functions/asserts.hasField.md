# asserts.hasField

Vérifie qu'une structure possède un champ.

## 📝 Syntaxe

- asserts.hasField(s, fieldName)
- [res, msg] = asserts.hasField(s, fieldName)

## 📥 Argument d'entrée

- s - Valeur structure.
- fieldName - Nom de champ attendu sous forme de vecteur de caractères ou scalaire string.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque s contient fieldName. 

Les entrées non structure invalides levent immédiatement une erreur d'argument.

## 💡 Exemples

Existing field

```matlab
S = struct('a', 1); asserts.hasField(S, 'a');
```
Capture a missing field

```matlab
S = struct('a', 1); [res, msg] = asserts.hasField(S, 'b');
```


## 🔗 Voir aussi

[asserts.hasFields](../assert_functions/asserts.hasFields.md), [asserts.fields](../assert_functions/asserts.fields.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
