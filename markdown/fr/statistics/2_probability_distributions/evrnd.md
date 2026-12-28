# evrnd

Nombres aléatoires de loi extrême value

## 📝 Syntaxe

- r = evrnd(mu, sigma)
- r = evrnd(mu, sigma, sz)
- r = evrnd(mu, sigma, sz1, ..., szN)

## 📥 Argument d'entrée

- mu - scalaire ou tableau réel : paramètre de position.
- sigma - scalaire ou tableau positif : paramètre d'échelle.
- sz - scalaire, vecteur ou dimensions séparées par des virgules : taille de sortie.

## 📤 Argument de sortie

- r - tableau : valeurs aléatoires.

## 📄 Description


<b>evrnd</b> génère des valeurs aléatoires de loi extrême value.

## 💡 Exemple



```matlab
rng(0);
r = evrnd(0, 1, 2, 3);
```


## 🔗 Voir aussi

[evpdf](../../statistics/2_probability_distributions/evpdf.md), [evcdf](../../statistics/2_probability_distributions/evcdf.md), [evinv](../../statistics/2_probability_distributions/evinv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
