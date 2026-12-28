# anova2

Analyse de variance a deux facteurs.

## 📝 Syntaxe

- p = anova2(Y)
- p = anova2(Y, reps)
- p = anova2(Y, reps, displayopt)
- [p, tbl, stats] = anova2(...)

## 📄 Description


<b>anova2</b> effectue une analyse de variance équilibrée a deux facteurs. Les lignes représentent les niveaux du facteur ligne et les colonnes les niveaux du facteur colonne. 

Lorsque <b>reps</b> est supérieur à un, chaque niveau du facteur ligne occupé <b>reps</b> lignes consécutives. Les p-values retournées testent les colonnes, les lignes et l'interaction. Sans repetition, l'interaction n'est pas estimée. 

<b>displayopt</b> peut valoir <b>'on'</b> ou <b>'off'</b>.

## 💡 Exemple



```matlab
Y = [8 9 6; 7 8 5; 9 10 7; 12 14 11; 13 15 12; 11 13 10];
[p, tbl, stats] = anova2(Y, 2, 'off')
```


## 🔗 Voir aussi

[anova1](../../statistics/4_anova/anova1.md), [fcdf](../../statistics/2_probability_distributions/fcdf.md), [vartest2](../../statistics/3_hypothesis_tests/vartest2.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
