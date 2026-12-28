# geornd

Nombres aléatoires géométriques

## 📝 Syntaxe

- r = geornd(p)
- r = geornd(p, sz)
- r = geornd(p, sz1, ..., szN)

## 📥 Argument d'entrée

- p - scalaire ou tableau dans l'intervalle [0, 1] : probabilité de succès.
- sz - scalaire, vecteur ou dimensions séparées par des virgules : taille de la sortie.

## 📤 Argument de sortie

- r - tableau : valeurs aléatoires.

## 📄 Description


<b>geornd</b> génère des valeurs aléatoires de loi géométrique.

## 💡 Exemple



```matlab
rng(0);
r = geornd(0.25, 2, 3);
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
