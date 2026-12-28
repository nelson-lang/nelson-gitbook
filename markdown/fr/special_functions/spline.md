# spline

Interpolation par spline cubique.

## 📝 Syntaxe

- yq = spline(x, y, xq)
- pp = spline(x, y)

## 📥 Argument d'entrée

- x - Points d'échantillonnage.
- y - Valeurs échantillonnées.
- xq - Points de requête.

## 📤 Argument de sortie

- yq - Valeurs interpolées.
- pp - Structure polynomiale par morceaux.

## 📄 Description


<b>spline</b> évalue une spline cubique not-a-knot ou retourne sa forme polynomiale par morceaux.

Les points d'échantillonnage peuvent être donnés dans n'importe quel ordre ; ils sont triés avec leurs valeurs. Les points où <b>x</b> ou <b>y</b> vaut NaN sont ignorés avec un avertissement, et des points d'échantillonnage répétés provoquent une erreur.

## 💡 Exemple



```matlab
yq = spline(1:4, [0 1 0 1], [1.5 2.5])
```


## 🔗 Voir aussi

[interp1](../special_functions/interp1.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
