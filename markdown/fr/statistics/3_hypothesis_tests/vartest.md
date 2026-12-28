# vartest

Test du chi-square pour une variance

## 📝 Syntaxe

- h = vartest(x, v)
- h = vartest(x, v, 'Alpha', alpha)
- h = vartest(x, v, 'Tail', tail)
- h = vartest(x, v, 'Dim', dim)
- [h, p, ci, stats] = vartest(...)

## 📥 Argument d'entrée

- x - tableau numérique réel : données d'échantillon.
- v - scalaire réel non négatif : variance supposée.
- alpha - scalaire dans (0,1), 0.05 par défaut : niveau de signification.
- tail - 'both', 'right' ou 'left'.
- dim - entier positif : dimension de calcul.

## 📤 Argument de sortie

- h - tableau logique : décision du test.
- p - tableau : p-values.
- ci - tableau a 2 lignes : intervalles de confiance de la variance.
- stats - structure avec les champs chisqstat et df.

## 📄 Description


<b>vartest</b> effectue un test de variance chi-square le long de la première dimension non singleton sauf si <b>Dim</b> est spécifié. 

Les valeurs NaN sont ignorées dans chaque tranche testée.

## 💡 Exemple



```matlab
x = [4.5 4.8 5.1 5.4 5.7 6.0];
[h, p, ci, stats] = vartest(x, 0.4);
[h2, p2] = vartest(x, 0.2, 'Tail', 'right');
```


## 🔗 Voir aussi

[var](../../statistics/1_descriptive_statistics_visualization/var.md), [std](../../statistics/1_descriptive_statistics_visualization/std.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
