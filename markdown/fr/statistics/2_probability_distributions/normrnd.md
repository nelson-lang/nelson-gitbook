# normrnd

Nombres aléatoires normaux

## 📝 Syntaxe

- r = normrnd(mu, sigma)
- r = normrnd(mu, sigma, sz)
- r = normrnd(mu, sigma, sz1, ..., szN)

## 📥 Argument d'entrée

- mu - scalaire réel ou tableau : moyenne.
- sigma - scalaire réel ou tableau : écart-type.
- sz - vecteur de taille ou scalaires de taille pour la sortie.

## 📤 Argument de sortie

- r - tableau : valeurs aléatoires.

## 📄 Description


<b>normrnd</b> génère des nombres aléatoires selon des lois normales avec le générateur global de Nelson. 

Les paramètres scalaires sont étendus a la taille demandée. Les écarts-types négatifs produisent des valeurs NaN.

## 💡 Exemple



```matlab
rng(0);
r = normrnd(0, 1, 3, 4);
r2 = normrnd([0 10], [1 2]);
```


## 🔗 Voir aussi

[normcdf](../../statistics/2_probability_distributions/normcdf.md), [norminv](../../statistics/2_probability_distributions/norminv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
