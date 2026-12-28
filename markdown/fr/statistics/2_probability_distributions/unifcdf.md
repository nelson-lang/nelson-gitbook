# unifcdf

Fonction de répartition uniforme continue

## 📝 Syntaxe

- p = unifcdf(x)
- p = unifcdf(x, a, b)
- p = unifcdf(..., 'upper')

## 📥 Argument d'entrée

- x - tableau numérique réel.
- a - borne inférieure, 0 par défaut.
- b - borne supérieure, 1 par défaut.

## 📤 Argument de sortie

- p - probabilités cumulées ou de queue supérieure.

## 📄 Description


<b>unifcdf</b> calculé par défaut les probabilités de queue inférieure uniforme continue et les probabilités de queue supérieure avec <b>'upper'</b>.

## 💡 Exemple



```matlab
x = 0:0.25:1;
p = unifcdf(x);
q = unifcdf(x, 'upper');
```


## 🔗 Voir aussi

[unifpdf](../../statistics/2_probability_distributions/unifpdf.md), [unifinv](../../statistics/2_probability_distributions/unifinv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
