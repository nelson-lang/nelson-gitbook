# assert\_isequal

Nom historique de asserts.isequal.

## 📝 Syntaxe

- assert\_isequal(computed, expected)
- assert\_isequal(computed, expected, message)
- res = assert\_isequal(computed, expected)
- [res, msg] = assert\_isequal(computed, expected)

## 📥 Argument d'entrée

- computed - Valeur calculée.
- expected - Valeur attendue.
- message - Message d'échec personnalisé optionnel.

## 📤 Argument de sortie

- res - true si les valeurs sont égales, false sinon.
- msg - Message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


<b>assert\_isequal</b> est conservée pour compatibilité. 

Pour la documentation complète, utiliser [asserts.isequal](../assert_functions/asserts.isequal.md).

## Fonction(s) utilisée(s)

isequaln

## 💡 Exemples

Appel historique

```matlab
assert_isequal([1 2], [1 2]);
```
Appel canonique

```matlab
asserts.isequal([1 2], [1 2]);
```


## 🔗 Voir aussi

[asserts.isequal](../assert_functions/asserts.isequal.md), [isequaln](../elementary_functions/7_indexing_dimensions/isequaln.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | documentée comme nom historique de asserts.isequal |

<!--
## 👤 Auteur

Allan CORNET
-->
