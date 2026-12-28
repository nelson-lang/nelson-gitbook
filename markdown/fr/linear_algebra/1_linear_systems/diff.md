# diff

Différences et dérivées approximatives.

## 📝 Syntaxe

- Y = diff(X)
- Y = diff(X, n)
- Y = diff(X, n, dim)

## 📥 Argument d'entrée

- X - vector or matrix (real or single)
- n - différence order: positive integer scalar or []
- dim - dimension: positive integer scalar

## 📤 Argument de sortie

- Y - difference array: vector or matrix.

## 📄 Description


Si <b>X</b> est un vecteur de longueur<b>n</b>, le résultat de <b>diff(X)</b> est un vecteur des premières différences<b>X(2) - X(1), ..., X(n) - X(n-1)</b>. 

Si <b>X</b> est une matrice, le résultat de <b>diff(X)</b> est une matrice des différences de colonnes le long de la première dimension non-singleton. 

<b>diff(X, n)</b> applique <b>diff</b> <b>n</b> fois le long de cette dimension. Lorsque <b>n</b> n'est pas inférieur à sa longueur, le résultat est vide le long de celle-ci (les autres dimensions sont conservées). <b>diff(X, n, dim)</b> travaille le long de <b>dim</b>, qui peut se situer après la dernière dimension de <b>X</b> (sa longueur vaut alors 1). 

Pour un tableau datetime, <b>diff</b> renvoie le temps écoulé entre éléments consécutifs sous forme de tableau duration (un changement d'heure d'été est pris en compte). Pour un tableau duration, le résultat conserve le format d'affichage de <b>X</b>.

## 💡 Exemples



```matlab
h = .01; x = 0:h:pi;
X = sin(x.^2);
R = diff(X)
```
Temps écoulé entre des valeurs datetime.

```matlab
t = datetime(2024, 10, 27, 0, 30, 0, 'TimeZone', 'Europe/Paris') + hours([0 1 2 4]);
d = diff(t)
```


## 🔗 Voir aussi

[sum](../../data_analysis/sum.md), [prod](../../data_analysis/prod.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | entrées datetime et duration ; un ordre non inférieur à la longueur donne un résultat vide le long de la dimension ; toute dimension après la dernière. |

<!--
## 👤 Auteur

Allan CORNET
-->
