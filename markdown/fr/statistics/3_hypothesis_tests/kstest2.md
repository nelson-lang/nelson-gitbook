# kstest2

Test de Kolmogorov-Smirnov a deux échantillons

## 📝 Syntaxe

- h = kstest2(x1, x2)
- h = kstest2(x1, x2, 'Alpha', alpha)
- h = kstest2(x1, x2, 'Tail', tail)
- [h, p, ks2stat] = kstest2(...)

## 📥 Argument d'entrée

- x1 - vecteur réel : premier échantillon.
- x2 - vecteur réel : second échantillon.
- alpha - scalaire dans (0,1), 0.05 par défaut : niveau de signification.
- tail - 'unequal', 'larger' ou 'smaller'.

## 📤 Argument de sortie

- h - scalaire logique : décision du test.
- p - p-value asymptotique.
- ks2stat - statistique du test a deux échantillons.

## 📄 Description


<b>kstest2</b> compare les distributions empiriques de deux vecteurs d'échantillons. 

Les valeurs NaN sont ignorées indépendamment avant le tri et le calcul des distributions empiriques.

## 💡 Exemple



```matlab
x1 = [1 2 3 4 5];
x2 = [2 3 4 6 8 10];
[h, p, ks2stat] = kstest2(x1, x2);
[h2, p2] = kstest2(x1, x2, 'Tail', 'larger');
```


## 🔗 Voir aussi

[kstest](../../statistics/3_hypothesis_tests/kstest.md), [ttest2](../../statistics/3_hypothesis_tests/ttest2.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
