# asserts.empty

Vérifie qu'une valeur est vide.

## 📝 Syntaxe

- asserts.empty(value)
- [res, msg] = asserts.empty(value)

## 📥 Argument d'entrée

- value - Valeur à tester.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsque value n'a aucun élément. 

Les diagnostics incluent les dimensions calculées.

## 💡 Exemples

Empty value

```matlab
asserts.empty([]);
```
Capture a non-empty value

```matlab
[res, msg] = asserts.empty(1);
```


## 🔗 Voir aussi

[asserts.notempty](../assert_functions/asserts.notempty.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
