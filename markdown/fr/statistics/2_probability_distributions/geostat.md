# geostat

Moyenne et variance géométriques

## 📝 Syntaxe

- [m, v] = geostat(p)

## 📥 Argument d'entrée

- p - scalaire ou tableau dans l'intervalle [0, 1] : probabilité de succès.

## 📤 Argument de sortie

- m - tableau : moyennes.
- v - tableau : variances.

## 📄 Description


<b>geostat</b> retourne la moyenne et la variance de la loi géométrique.

## 💡 Exemple



```matlab
[m, v] = geostat(0.25);
```


## 🔗 Voir aussi

[geopdf](../../statistics/2_probability_distributions/geopdf.md), [geocdf](../../statistics/2_probability_distributions/geocdf.md), [geoinv](../../statistics/2_probability_distributions/geoinv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
