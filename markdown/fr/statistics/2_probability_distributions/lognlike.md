# lognlike

Log-vraisemblance négative lognormale

## 📝 Syntaxe

- nlogL = lognlike(params, x)
- [nlogL, avar] = lognlike(params, x, censoring, freq)

## 📥 Argument d'entrée

- params - vecteur à deux éléments : paramètres mu et sigma.
- x - tableau réel positif fini non vide : données d'échantillon.
- censoring - tableau contenant les valeurs 0 ou 1 : indicateurs de censure à droite.
- freq - tableau de valeurs finies non négatives : fréquences des observations.

## 📤 Argument de sortie

- nlogL - scalaire : log-vraisemblance négative.
- avar - tableau 2 par 2 : matrice de covariance approchée.

## 📄 Description


<b>lognlike</b> évalue la log-vraisemblance négative de la distribution lognormale.

## 💡 Exemple



```matlab
x = [0.5 1 2 3 5 8];
phat = lognfit(x);
nlogL = lognlike(phat, x);
```


## 🔗 Voir aussi

[lognfit](../../statistics/2_probability_distributions/lognfit.md), [lognpdf](../../statistics/2_probability_distributions/lognpdf.md), [logncdf](../../statistics/2_probability_distributions/logncdf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
