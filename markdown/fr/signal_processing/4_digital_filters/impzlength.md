# impzlength

Longueur estimée d'une réponse impulsionnelle.

## 📝 Syntaxe

- N = impzlength(B, A)
- N = impzlength(B, A, tolerance)

## 📥 Argument d'entrée

- B - coefficients du numérateur.
- A - coefficients du dénominateur.
- tolerance - tolérance de troncature de la réponse.

## 📤 Argument de sortie

- N - longueur estimée.

## 📄 Description


<b>impzlength</b> retourne une longueur pratique pour les calculs de réponse impulsionnelle.

## 💡 Exemple



```matlab

n = impzlength([1 1], 1);

```


## 🔗 Voir aussi

[impz](../../signal_processing/4_digital_filters/impz.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
