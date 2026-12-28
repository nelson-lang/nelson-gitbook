# contour3

Tracé de contours 3D d'une matrice

## 📝 Syntaxe

- contour3(Z)
- contour3(X, Y, Z)
- contour3(..., levels)
- contour3(..., LineSpec)
- contour3(ax, ...)
- M = contour3(...)
- [M, h] = contour3(...)

## 📥 Argument d'entrée

- X - Coordonnées x : vecteur ou matrice.
- Y - Coordonnées y : vecteur ou matrice.
- Z - Coordonnées z : vecteur ou matrice.
- levels - Niveaux de contours : scalaire ou vecteur.
- LineSpec - Style et couleur de ligne
- ax - Un objet graphique scalaire : conteneur parent, spécifié comme axes.

## 📤 Argument de sortie

- M - Matrice de contours.
- h - Un objet graphique : type contour.

## 📄 Description


<b>contour3(Z)</b> génère un tracé de contours 3D illustrant les isolignes de la matrice Z, où Z représente les hauteurs sur le plan x-y. 

Les coordonnées x et y dans le plan correspondent respectivement aux indices de colonnes et de lignes de Z. 

Pour spécifier les coordonnées x et y pour les valeurs de Z, utilisez <b>contour3(X,Y,Z)</b>. 

Les axes gardent des limites ajustées aux données : <b>XLimitMethod</b>, <b>YLimitMethod</b> et <b>ZLimitMethod</b> valent <b>tight</b>, et les limites couvrent la grille des données, pas seulement les lignes tracées. 

Avec <b>ShowText</b> à <b>'on'</b>, les étiquettes prennent leur place sur les lignes vues de dessus et flottent à la hauteur de leur niveau : une vue change l'endroit où elles apparaissent, pas leur nombre.

## 💡 Exemple



```matlab
f = figure();
[X,Y,Z] = sphere(50);
[M, C ]= contour3(X,Y,Z);
C.LineWidth = 3;
```
<img src="contour3_1.svg" align="middle"/>


## 🔗 Voir aussi

[contour](../../../graphics/1_plots/3_contour_plots/contour.md), [contourc](../../../graphics/1_plots/3_contour_plots/contourc.md), [contourf](../../../graphics/1_plots/3_contour_plots/contourf.md), [clabel](../../../graphics/1_plots/3_contour_plots/clabel.md), [surf](../../../graphics/1_plots/7_surfaces_volumes_polygons/surf.md), [mesh](../../../graphics/1_plots/7_surfaces_volumes_polygons/mesh.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.3.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
