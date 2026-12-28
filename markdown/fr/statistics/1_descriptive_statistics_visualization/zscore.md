# zscore

Scores z standardises.

## 📝 Syntaxe

- Z = zscore(X)
- Z = zscore(X, flag)
- Z = zscore(X, flag, dim)
- Z = zscore(X, flag, vecdim)
- Z = zscore(X, flag, 'all')
- [Z, mu, sigma] = zscore(...)

## 📄 Description


<b>zscore</b> centre et réduit des données numériques en soustrayant la moyenne puis en divisant par l'écart type. 

<b>flag</b> vaut 0 pour l'écart type d'échantillon et 1 pour l'écart type de population. Les échantillons contenant <b>NaN</b> retournent des scores <b>NaN</b>. Les échantillons constants retournent des scores nuls.

## 💡 Exemple



```matlab
X = [1 2 3; 4 5 6];
[Z, mu, sigma] = zscore(X, 0, 1)
```


## 🔗 Voir aussi

[mean](../../statistics/1_descriptive_statistics_visualization/mean.md), [std](../../statistics/1_descriptive_statistics_visualization/std.md), [var](../../statistics/1_descriptive_statistics_visualization/var.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
