# raylrnd

Nombres aléatoires Rayleigh

## 📝 Syntaxe

- r = raylrnd(b)
- r = raylrnd(b, sz)
- r = raylrnd(b, sz1, ..., szN)

## 📥 Argument d'entrée

- b - scalaire positif ou tableau : paramètre d'échelle.
- sz - vecteur de taille ou scalaires de taille pour la sortie.

## 📤 Argument de sortie

- r - tableau : valeurs aléatoires.

## 📄 Description


<b>raylrnd</b> génère des nombres aléatoires Rayleigh avec le générateur global de Nelson.

## 💡 Exemple



```matlab
rng(0);
r = raylrnd(2, [2 3]);
```


## 🔗 Voir aussi

[raylpdf](../../statistics/2_probability_distributions/raylpdf.md), [raylstat](../../statistics/2_probability_distributions/raylstat.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
