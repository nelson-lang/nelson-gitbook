# assert\_isfalse

Nom historique de asserts.isfalse.

## 📝 Syntaxe

- assert\_isfalse(condition)
- assert\_isfalse(condition, message)
- [res, msg] = assert\_isfalse(condition)
- [res, msg] = assert\_isfalse(condition, message)

## 📥 Argument d'entrée

- condition - Scalaire ou tableau logique à tester. Chaque entrée doit être false.
- message - Message d'échec personnalisé optionnel.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - Message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


<b>assert\_isfalse</b> est conservée pour compatibilité. 

Pour la documentation complète, utiliser [asserts.isfalse](../assert_functions/asserts.isfalse.md).

## 💡 Exemples

Appel historique

```matlab
assert_isfalse(3 == 4);
```
Appel canonique

```matlab
asserts.isfalse(false);
```


## 🔗 Voir aussi

[asserts.isfalse](../assert_functions/asserts.isfalse.md), [assert](../assert_functions/assert.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | documentée comme nom historique de asserts.isfalse |

<!--
## 👤 Auteur

Allan CORNET
-->
