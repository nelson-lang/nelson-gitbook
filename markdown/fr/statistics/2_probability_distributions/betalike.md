# betalike

Oppose de la log-vraisemblance beta

## 📝 Syntaxe

- nlogL = betalike(params, x)
- [nlogL, avar] = betalike(params, x)

## 📥 Argument d'entrée

- params - vecteur réel positif a deux éléments : paramètres de forme de la loi beta.
- x - tableau réel non vide de valeurs finies dans l'intervalle ouvert (0, 1) : données observées.

## 📤 Argument de sortie

- nlogL - scalaire : oppose de la log-vraisemblance.
- avar - tableau 2 par 2 : estimation de covariance asymptotique.

## 📄 Description


<b>betalike</b> retourne l'oppose de la log-vraisemblance pour des données de loi beta et l'estimation de covariance asymptotique.

## 💡 Exemple



```matlab
x = [0.12 0.2 0.35 0.5 0.7 0.85];
[nlogL, avar] = betalike([1.5 1.8], x);
```


## 🔗 Voir aussi

[betafit](../../statistics/2_probability_distributions/betafit.md), [betapdf](../../statistics/2_probability_distributions/betapdf.md), [betacdf](../../statistics/2_probability_distributions/betacdf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
