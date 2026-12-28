# nansum

Somme, en ignorant les valeurs NaN.

## 📝 Syntaxe

- y = nansum(X)
- y = nansum(X, dim)
- y = nansum(X, vecdim)
- y = nansum(X, 'all')

## 📄 Description


<b>nansum</b> calcule la somme après suppression des valeurs <b>NaN</b> de chaque tranche traitée ; une tranche uniquement composée de <b>NaN</b> a pour somme <b>0</b>. 

La dimension de travail par défaut est la première dimension non singulière. 

Équivalent à <b>sum(X, ..., 'omitnan')</b>.

## 💡 Exemple



```matlab
y = nansum([1 NaN 3 NaN 5])
```


## 🔗 Voir aussi

[sum](../../data_analysis/sum.md), [nanmean](../../statistics/1_descriptive_statistics_visualization/nanmean.md), [nanmax](../../statistics/1_descriptive_statistics_visualization/nanmax.md), [nanmin](../../statistics/1_descriptive_statistics_visualization/nanmin.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
