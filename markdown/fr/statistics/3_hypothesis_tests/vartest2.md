# vartest2

Test F pour égalité des variances

## 📝 Syntaxe

- h = vartest2(x, y)
- h = vartest2(x, y, 'Alpha', alpha)
- h = vartest2(x, y, 'Tail', tail)
- h = vartest2(x, y, 'Dim', dim)
- [h, p, ci, stats] = vartest2(...)

## 📥 Argument d'entrée

- x - tableau numérique réel : premier échantillon.
- y - tableau numérique réel : second échantillon.
- alpha - scalaire dans (0,1), 0.05 par défaut : niveau de signification.
- tail - 'both', 'right' ou 'left'.
- dim - entier positif : dimension de calcul.

## 📤 Argument de sortie

- h - tableau logique : décision du test.
- p - tableau : p-values.
- ci - tableau a 2 lignes : intervalles de confiance du rapport de variances.
- stats - structure avec les champs fstat, df1 et df2.

## 📄 Description


<b>vartest2</b> effectue un test F comparant deux variances d'échantillons le long de la première dimension non singleton sauf si <b>Dim</b> est spécifié. 

Les valeurs NaN sont ignorées indépendamment dans chaque échantillon testé.

## 💡 Exemple



```matlab
x = [4.5 4.8 5.1 5.4 5.7 6.0];
y = [3.9 4.1 4.2 4.4 4.5];
[h, p, ci, stats] = vartest2(x, y);
```


## 🔗 Voir aussi

[vartest](../../statistics/3_hypothesis_tests/vartest.md), [var](../../statistics/1_descriptive_statistics_visualization/var.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
