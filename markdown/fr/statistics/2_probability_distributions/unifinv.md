# unifinv

Fonction de répartition inverse uniforme continue

## 📝 Syntaxe

- x = unifinv(p)
- x = unifinv(p, a, b)

## 📥 Argument d'entrée

- p - tableau numérique réel de probabilités.
- a - borne inférieure, 0 par défaut.
- b - borne supérieure, 1 par défaut.

## 📤 Argument de sortie

- x - valeurs inversés de queue inférieure uniforme continue.

## 📄 Description


<b>unifinv</b> calcule les probabilités inversés de queue inférieure de la distribution uniforme continue.

## 💡 Exemple



```matlab
p = [0.25 0.5 0.75];
x = unifinv(p, -1, 1);
```


## 🔗 Voir aussi

[unifcdf](../../statistics/2_probability_distributions/unifcdf.md), [unifpdf](../../statistics/2_probability_distributions/unifpdf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
