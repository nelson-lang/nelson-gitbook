# assert\_istrue

Nom historique de asserts.istrue.

## 📝 Syntaxe

- assert\_istrue(condition)
- assert\_istrue(condition, message)
- [res, msg] = assert\_istrue(condition)
- [res, msg] = assert\_istrue(condition, message)

## 📥 Argument d'entrée

- condition - Scalaire ou tableau logique à tester. Chaque entrée doit être true.
- message - Message d'échec personnalisé optionnel.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - Message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


<b>assert\_istrue</b> est conservée pour compatibilité. 

Pour la documentation complète, utiliser [asserts.istrue](../assert_functions/asserts.istrue.md).

## 💡 Exemples

Appel historique

```matlab
assert_istrue(3 == 3);
```
Appel canonique

```matlab
asserts.istrue(true);
```


## 🔗 Voir aussi

[asserts.istrue](../assert_functions/asserts.istrue.md), [assert](../assert_functions/assert.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | documentée comme nom historique de asserts.istrue |

<!--
## 👤 Auteur

Allan CORNET
-->
