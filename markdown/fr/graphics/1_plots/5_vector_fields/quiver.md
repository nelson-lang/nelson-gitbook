# quiver

Trace de champ vectoriel 2-D.

## 📝 Syntaxe

- quiver(U, V)
- quiver(X, Y, U, V)
- quiver(..., scale)
- quiver(..., LineSpec)
- quiver(..., propertyName, propertyValue)
- quiver(parent, ...)
- h = quiver(...)

## 📥 Argument d'entrée

- X, Y - Coordonnées des bases des flèches, sous forme de scalaires, vecteurs ou matrices.
- U, V - Composantes vectorielles, sous forme de tableaux numériques de même taille.
- scale - Facteur d'échelle automatique. Utiliser 0 pour désactiver l'échelle automatique.
- LineSpec - Spécification de style de ligne, marqueur et couleur.
- parent - Parent axes ou hggroup.
- propertyName - Nom de propriété sous forme de chaîne scalaire ou de vecteur de caractères.
- propertyValue - Valeur de propriété.

## 📤 Argument de sortie

- h - Objet graphique quiver.

## 📄 Description


<b>quiver(U,V)</b> trace des flèches avec les composantes vectorielles <b>U</b> et <b>V</b> sur une grille régulière. 

<b>quiver(X,Y,U,V)</b> trace les flèches aux coordonnées données par <b>X</b> et <b>Y</b>. 

L'objet retourne à le type <b>quiver</b>. Ses propriétés publiques incluent <b>XData</b>, <b>YData</b>, <b>UData</b>, <b>VData</b>, <b>WData</b>, <b>AutoScale</b>, <b>AutoScaleFactor</b>, <b>ScaleFactor</b>, <b>Color</b>, <b>LineStyle</b>, <b>LineWidth</b>, <b>Marker</b>, <b>MarkerSize</b>, <b>MaxHeadSize</b>, <b>ShowArrowHead</b>, <b>Alignment</b>, <b>DisplayName</b> et les propriétés graphiques communes. 

Voir [proprietes de quiver](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.quiver.properties.md) pour la liste complète des propriétés.

## 💡 Exemples

Tracer un champ vectoriel sur une grille régulière.

```matlab
[X, Y] = meshgrid(-2:0.5:2, -2:0.5:2);
U = -Y;
V = X;
h = quiver(X, Y, U, V);
axis equal
```
<img src="quiver_1.svg" align="middle"/>
Styliser les flèches et désactiver l'échelle automatique.

```matlab
x = 1:5;
y = [1 2 1 2 1];
u = [1 0 -1 0 1];
v = [0 1 0 -1 0];
h = quiver(x, y, u, v, 0, 'r--o', 'LineWidth', 1.5);
h.ShowArrowHead = 'on';
```
<img src="quiver_2.svg" align="middle"/>


## 🔗 Voir aussi

[proprietes de quiver](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.quiver.properties.md), [meshgrid](../../../elementary_functions/1_array_creation_shape/meshgrid.md), [quiver3](../../../graphics/1_plots/5_vector_fields/quiver3.md), [plot](../../../graphics/1_plots/1_line_plots/plot.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | objet graphique quiver natif |

<!--
## 👤 Auteur

Allan CORNET
-->
