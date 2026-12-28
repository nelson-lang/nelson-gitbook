# asserts.hasFields

Vérifie qu'une structure possède tous les champs attendus.

## 📝 Syntaxe

- asserts.hasFields(s, expectedFields)
- [res, msg] = asserts.hasFields(s, expectedFields)

## 📥 Argument d'entrée

- s - Valeur structure.
- expectedFields - Liste de noms de champs sous forme de vecteur de caractères, scalaire string, tableau de strings ou cellule de vecteurs de caractères.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque chaque champ attendu existe dans s. 

Les champs supplémentaires dans s sont autorisés.

## 💡 Exemples

Fields present

```matlab
S = struct('a', 1, 'b', 2); asserts.hasFields(S, {'a', 'b'});
```
Capture a missing field

```matlab
S = struct('a', 1); [res, msg] = asserts.hasFields(S, {'a', 'b'});
```


## 🔗 Voir aussi

[asserts.hasField](../assert_functions/asserts.hasField.md), [asserts.fields](../assert_functions/asserts.fields.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
