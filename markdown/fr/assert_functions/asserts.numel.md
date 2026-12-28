# asserts.numel

Vérifie le nombre d'éléments d'une valeur.

## 📝 Syntaxe

- asserts.numel(value, n)
- [res, msg] = asserts.numel(value, n)

## 📥 Argument d'entrée

- value - valeur à tester.
- n - nombre d'éléments attendu.

## 📤 Argument de sortie

- res - true si la valeur contient n éléments.
- msg - message d'échec de l'assertion.

## 📄 Description


<b>asserts.numel</b> vérifie le nombre d'éléments.

## Fonction(s) utilisée(s)

numel

## 💡 Exemple

Vérifier le nombre d'éléments :

```matlab
asserts.numel(ones(2, 3), 6);
```


## 🔗 Voir aussi

[asserts.size](../assert_functions/asserts.size.md), [asserts.sameSize](../assert_functions/asserts.sameSize.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
