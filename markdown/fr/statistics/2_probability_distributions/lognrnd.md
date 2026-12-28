# lognrnd

Nombres aléatoires lognormaux

## 📝 Syntaxe

- r = lognrnd(mu, sigma)
- r = lognrnd(mu, sigma, sz)
- r = lognrnd(mu, sigma, sz1, ..., szN)

## 📥 Argument d'entrée

- mu - scalaire réel ou tableau : moyenne des valeurs logarithmiques.
- sigma - scalaire non négatif ou tableau : écart-type des valeurs logarithmiques.
- sz - vecteur de taille ou scalaires de taille pour la sortie.

## 📤 Argument de sortie

- r - tableau : valeurs aléatoires.

## 📄 Description


<b>lognrnd</b> génère des nombres aléatoires lognormaux avec le générateur global de Nelson. 

Les paramètres scalaires sont étendus a la taille demandée. Les écarts-types négatifs produisent des valeurs NaN.

## 💡 Exemple



```matlab
rng(0);
r = lognrnd(0, 1, [2 3]);
```


## 🔗 Voir aussi

[lognpdf](../../statistics/2_probability_distributions/lognpdf.md), [lognstat](../../statistics/2_probability_distributions/lognstat.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
