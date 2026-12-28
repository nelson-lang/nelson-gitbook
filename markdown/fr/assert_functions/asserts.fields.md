# asserts.fields

Vérifie l'ensemble exact des champs d'une structure.

## 📝 Syntaxe

- asserts.fields(s, expectedFields)
- [res, msg] = asserts.fields(s, expectedFields)

## 📥 Argument d'entrée

- s - Valeur structure.
- expectedFields - Liste exacte des noms de champs. L'ordre des champs est ignoré.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque s n'a aucun champ manquant et aucun champ supplémentaire. 

Utiliser asserts.hasFields lorsque les champs supplémentaires sont autorisés.

## 💡 Exemples

Exact field set

```matlab
S = struct('a', 1, 'b', 2); asserts.fields(S, {'b', 'a'});
```
Capture an extra field

```matlab
S = struct('a', 1, 'b', 2); [res, msg] = asserts.fields(S, {'a'});
```


## 🔗 Voir aussi

[asserts.hasFields](../assert_functions/asserts.hasFields.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
