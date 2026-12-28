# inpolygon

Points à l'intérieur ou sur le bord d'un polygone.

## 📝 Syntaxe

- in = inpolygon(xq, yq, xv, yv)
- [in, on] = inpolygon(xq, yq, xv, yv)

## 📥 Argument d'entrée

- xq, yq - coordonnées des points testés : tableaux de même taille.
- xv, yv - sommets du polygone. <b>NaN</b> sépare plusieurs boucles.

## 📤 Argument de sortie

- in - tableau logique : <b>true</b> pour les points à l'intérieur ou sur le bord.
- on - tableau logique : <b>true</b> pour les points sur le bord.

## 📄 Description


<b>[in, on] = inpolygon(xq, yq, xv, yv)</b> teste chaque point par rapport au polygone. Le polygone est fermé automatiquement. 

Les boucles séparées par <b>NaN</b> sont combinées avec la règle pair-impair, donc une boucle à l'intérieur d'une autre fait un trou.

## 💡 Exemple



```matlab
xv = [0 1 1 0];
yv = [0 0 1 1];
[in, on] = inpolygon([0.5 2 1], [0.5 2 0.5], xv, yv)
```


## 🔗 Voir aussi

[polyarea](../geometry/polyarea.md), [polyshape](../geometry/polyshape.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
