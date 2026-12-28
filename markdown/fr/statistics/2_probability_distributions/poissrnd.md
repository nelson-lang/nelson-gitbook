# poissrnd

Nombres aléatoires de Poisson

## 📝 Syntaxe

- r = poissrnd(lambda)
- r = poissrnd(lambda, sz)
- r = poissrnd(lambda, sz1, ..., szN)

## 📥 Argument d'entrée

- lambda - scalaire positif ou nul ou tableau : paramètre de taux.
- sz - scalaire, vecteur ou dimensions séparées par des virgules : taille de la sortie.

## 📤 Argument de sortie

- r - tableau : valeurs aléatoires.

## 📄 Description


<b>poissrnd</b> génère des valeurs aléatoires de loi de Poisson.

## 💡 Exemple



```matlab
rng(0);
r = poissrnd(4, 2, 3);
```


## 🔗 Voir aussi

[poisspdf](../../statistics/2_probability_distributions/poisspdf.md), [poisscdf](../../statistics/2_probability_distributions/poisscdf.md), [poissinv](../../statistics/2_probability_distributions/poissinv.md), [poissstat](../../statistics/2_probability_distributions/poissstat.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
