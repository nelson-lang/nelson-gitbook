# asserts.type

Vérifie qu'une valeur a l'une des classes attendues.

## 📝 Syntaxe

- asserts.type(value, expectedTypes)
- [res, msg] = asserts.type(value, expectedTypes)

## 📥 Argument d'entrée

- value - Valeur à tester.
- expectedTypes - Nom de classe ou liste de noms de classes sous forme de tableau de strings ou cellule de vecteurs de caractères.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque class(value) est present dans expectedTypes. 

La liste des types attendus ne doit pas être vide.

## 💡 Exemples

One of several classes

```matlab
asserts.type(single(1), {'double', 'single'});
```
Capture a type failure

```matlab
[res, msg] = asserts.type(int32(1), {'double', 'single'});
```


## 🔗 Voir aussi

[asserts.class](../assert_functions/asserts.class.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
