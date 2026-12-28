# ttest2

Test t a deux échantillons

## 📝 Syntaxe

- h = ttest2(x, y)
- h = ttest2(x, y, 'Alpha', alpha)
- h = ttest2(x, y, 'Tail', tail)
- h = ttest2(x, y, 'Vartype', vartype)
- h = ttest2(x, y, 'Dim', dim)
- [h, p, ci, stats] = ttest2(...)

## 📥 Argument d'entrée

- x - tableau numérique réel : premier échantillon.
- y - tableau numérique réel : second échantillon.
- alpha - scalaire dans (0,1), 0.05 par défaut : niveau de signification.
- tail - 'both', 'right' ou 'left'.
- vartype - 'equal' par défaut ou 'unequal' pour le test de Welch.
- dim - entier positif : dimension de calcul.

## 📤 Argument de sortie

- h - tableau logique : décision du test.
- p - tableau : p-values.
- ci - tableau a 2 lignes : intervalles de confiance de la différence moyenne.
- stats - structure avec les champs tstat, df et sd.

## 📄 Description


<b>ttest2</b> effectue un test t a deux échantillons le long de la première dimension non singleton sauf si <b>Dim</b> est spécifié. 

Les valeurs NaN sont ignorées indépendamment dans chaque échantillon testé.

## 💡 Exemple



```matlab
x = [10 11 13 15 18];
y = [7 8 8 9];
[h, p, ci, stats] = ttest2(x, y, 'Vartype', 'unequal', 'Tail', 'right');
```


## 🔗 Voir aussi

[ttest](../../statistics/3_hypothesis_tests/ttest.md), [mean](../../statistics/1_descriptive_statistics_visualization/mean.md), [std](../../statistics/1_descriptive_statistics_visualization/std.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
