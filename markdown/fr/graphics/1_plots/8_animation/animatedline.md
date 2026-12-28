# animatedline

Créer une ligne animée.

## 📝 Syntaxe

- an = animatedline()
- an = animatedline(x, y)
- an = animatedline(x, y, z)
- an = animatedline(ax, ...)
- an = animatedline(..., propertyName, propertyValue)

## 📥 Argument d'entrée

- x, y, z - coordonnées numériques: scalaires ou tableaux avec le même nombre d'éléments.
- ax - axes cible ou objet groupe.
- propertyName - chaîne scalaire ou vecteur de caractères.
- propertyValue - valeur de propriété.

## 📤 Argument de sortie

- an - objet graphique de type animatedline.

## 📄 Description


<b>animatedline</b> crée une ligne animée sans point stocké. 

<b>animatedline(x, y)</b> crée une ligne animée initialisée avec des coordonnées deux dimensions. 

<b>animatedline(x, y, z)</b> crée une ligne animée initialisée avec des coordonnées trois dimensions. 

Utilisez <b>addpoints</b>, <b>clearpoints</b> et <b>getpoints</b> pour modifier ou lire les coordonnées stockées. 

<b>MaximumNumPoints</b> limite le nombre de points stockés et conserve les points les plus récents. 

Voir [proprietes de animatedline](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.animatedline.properties.md) pour la liste complète des propriétés.

## 💡 Exemple



```matlab
f = figure();
ax = axes('Parent', f);
an = animatedline(ax, 'Color', [0 0.4 0.8], 'LineWidth', 2);
x = linspace(0, 2*pi, 120);
addpoints(an, x, sin(x));
drawnow
```
<img src="animatedline.svg" align="middle"/>


## 🔗 Voir aussi

[proprietes de animatedline](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.animatedline.properties.md), [addpoints](../../../graphics/1_plots/8_animation/addpoints.md), [clearpoints](../../../graphics/1_plots/8_animation/clearpoints.md), [getpoints](../../../graphics/1_plots/8_animation/getpoints.md), [comet](../../../graphics/1_plots/8_animation/comet.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
