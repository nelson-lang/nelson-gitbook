# asserts.diff

Retourne les diagnostics d'égalité sans lever d'erreur.

## 📝 Syntaxe

- msg = asserts.diff(computed, expected)
- [res, msg] = asserts.diff(computed, expected)

## 📥 Argument d'entrée

- computed - Valeur calculée.
- expected - Valeur attendue.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


C'est un helper de diagnostic, pas une assertion qui lève une erreur. 

Il retourne le même style de message que asserts.isequal pour les échecs de comparaison.

## 💡 Exemples

Inspect a difference

```matlab
msg = asserts.diff([1 2], [1 3]);
```
Check equality status

```matlab
[res, msg] = asserts.diff([1 2], [1 2]);
```


## 🔗 Voir aussi

[asserts.isequal](../assert_functions/asserts.isequal.md), [asserts.isapprox](../assert_functions/asserts.isapprox.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
