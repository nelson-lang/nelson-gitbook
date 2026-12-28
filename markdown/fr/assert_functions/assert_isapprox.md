# assert\_isapprox

Nom historique de asserts.isapprox.

## 📝 Syntaxe

- assert\_isapprox(computed, expected)
- assert\_isapprox(computed, expected, precision)
- assert\_isapprox(computed, expected, precision, absolute\_tolerance)
- assert\_isapprox(computed, expected, message)
- res = assert\_isapprox(computed, expected)
- [res, msg] = assert\_isapprox(computed, expected)

## 📥 Argument d'entrée

- computed - Valeur numérique calculée.
- expected - Valeur numérique attendue.
- precision - Tolérance relative optionnelle.
- absolute\_tolerance - Tolérance absolue optionnelle.
- message - Message d'échec personnalisé optionnel.

## 📤 Argument de sortie

- res - true si les valeurs sont approximativement égales, false sinon.
- msg - Message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


<b>assert\_isapprox</b> est conservée pour compatibilité. 

La tolérance absolue s'applique aux tableaux numériques creux et pleins, y compris aux zéros implicites, selon les mêmes règles que asserts.isapprox. 

Pour la documentation complète, utiliser [asserts.isapprox](../assert_functions/asserts.isapprox.md).

## Fonction(s) utilisée(s)

isapproxnorm

## 💡 Exemples

Appel historique

```matlab
assert_isapprox(1.23456, 1.23457, 1e-5);
```
Appel canonique

```matlab
asserts.isapprox(1, 1 + 1e-8, 0, 1e-7);
```


## 🔗 Voir aussi

[asserts.isapprox](../assert_functions/asserts.isapprox.md), [isapproxnorm](../elementary_functions/7_indexing_dimensions/isapproxnorm.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | documentée comme nom historique de asserts.isapprox |

<!--
## 👤 Auteur

Allan CORNET
-->
