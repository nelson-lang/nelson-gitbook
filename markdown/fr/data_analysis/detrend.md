# detrend

Retire une tendance polynomiale.

## 📝 Syntaxe

- y = detrend(x)
- y = detrend(x, n)
- y = detrend(x, method)
- y = detrend(x, n, bp)

## 📥 Argument d'entrée

- x - un vecteur ou une matrice réelle. Pour une matrice, chaque colonne est traitée indépendamment.
- n - ordre de la tendance : 0 retire la moyenne, 1 (défaut) retire la droite de meilleur ajustement.
- method - 'constant' (équivalent à 0) ou 'linear' (équivalent à 1).
- bp - points de rupture donnés comme indices de lignes, produisant une tendance linéaire par morceaux continue.

## 📤 Argument de sortie

- y - les données privées de la tendance, de même taille et classe que <b>x</b>.

## 📄 Description


<b>detrend</b> retire une tendance polynomiale de faible degré par un ajustement aux moindres carrés et retourne le résidu. 

Par défaut la fonction retire une tendance linéaire. Avec <b>n</b> égal à 0 (ou la méthode <b>'constant'</b>) elle retire seulement la moyenne. Les points de rupture produisent une tendance linéaire par morceaux continue aux indices de lignes donnés. 

Une entrée vecteur ligne retourne un vecteur ligne ; une entrée vecteur colonne retourne un vecteur colonne.

## 💡 Exemples



```matlab
t = 0:0.1:2;
x = 3 * t + sin(t);
y = detrend(x)

```


```matlab
y = detrend([1 3 2 4 6], 'constant')

```


## 🔗 Voir aussi

[cumsum](../data_analysis/cumsum.md), [mean](../statistics/1_descriptive_statistics_visualization/mean.md), [polyfit](../polynomial_functions/polyfit.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
