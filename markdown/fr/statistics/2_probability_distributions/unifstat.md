# unifstat

Moyenne et variance uniformes continues

## 📝 Syntaxe

- [m, v] = unifstat(a, b)

## 📥 Argument d'entrée

- a - scalaire réel ou tableau : borne inférieure.
- b - scalaire réel ou tableau : borne supérieure.

## 📤 Argument de sortie

- m - tableau : moyennes.
- v - tableau : variances.

## 📄 Description


<b>unifstat</b> renvoie la moyenne et la variance élément par élément de lois uniformes continues. 

Les bornes scalaires sont étendues pour correspondre aux bornes tableau. Les intervalles invalides produisent des valeurs NaN.

## 💡 Exemple



```matlab
[m, v] = unifstat(0, 1);
a = 1:6;
b = 2 * a;
[m2, v2] = unifstat(a, b);
```


## 🔗 Voir aussi

[unifpdf](../../statistics/2_probability_distributions/unifpdf.md), [unifcdf](../../statistics/2_probability_distributions/unifcdf.md), [unifinv](../../statistics/2_probability_distributions/unifinv.md), [unifrnd](../../statistics/2_probability_distributions/unifrnd.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
