# legend

Ajoute une légende aux axes.

## 📝 Syntaxe

- legend()
- legend(label1, ..., labelN)
- legend(labels)
- legend(plotHandles, labels)
- legend('off')
- legend('hide')
- legend('show')
- legend('toggle')
- legend('boxon')
- legend('boxoff')
- legend(ax, ...)
- legend(ax, plotHandles, labels)
- legend(..., 'Location', lcn)
- legend(..., propertyName, propertyValue)
- L = legend(...)
- [L, icons, plots, text] = legend(...)

## 📥 Argument d'entrée

- label1, ..., labelN - définit les étiquettes de la légende.
- labels - cellule de vecteurs de caractères ou tableau de chaînes.
- plotHandles - objets graphiques a inclure dans la légende.
- 'off' - supprime la légende.
- 'toggle' - active ou désactive la visibilité de la légende.
- 'hide' - masque la légende.
- 'show' - affiche la légende.
- 'boxon' - affiche l'encadre autour de la légende.
- 'boxoff' - masque l'encadre autour de la légende.
- ax - axes ou axes polaires cible.
- lcn - emplacement de la légende. La valeur par défaut est 'northeast'.
- propertyName - chaîne scalaire ou vecteur ligne de caractères.
- propertyValue - une valeur.

## 📤 Argument de sortie

- L - un objet graphique de type legend.
- icons - vecteur d'objets graphiques réserve aux icônes de légende.
- plots - objets graphiques représentés par la légende.
- text - vecteur d'objets graphiques réserve aux textes de légende.

## 📄 Description


<b>legend</b> crée ou met à jour une légende attachée aux axes cibles. 

Si les étiquettes sont omises, elles sont prises depuis la propriété <b>DisplayName</b> des objets traces. Quand <b>AutoUpdate</b> vaut <b>on</b>, les nouveaux objets traces sont ajoutés automatiquement. 

L'objet renvoye a le type <b>legend</b> et prend en charge les propriétés <b>AutoUpdate</b>, <b>Box</b>, <b>BackgroundAlpha</b>, <b>Color</b>, <b>EdgeColor</b>, <b>FontName</b>, <b>FontSize</b>, <b>FontAngle</b>, <b>FontWeight</b>, <b>Interpréter</b>, <b>ItemHitFcn</b>, <b>LineWidth</b>, <b>Location</b>, <b>NumColumns</b>, <b>Orientation</b>, <b>IconColumnWidth</b>, <b>Direction</b>, <b>Position</b>, <b>String</b>, <b>TextColor</b>, <b>Units</b>, <b>Title</b>, ainsi que les propriétés communes des objets graphiques. 

<b>Emplacement de la légende sur le graphique :</b> 

'northeast' ou 'NE' : en haut à droite (par défaut). 

'north' ou 'N' : en haut au centre. 

'south' ou 'S' : en bas au centre. 

'east' ou 'E' : au milieu à droite. 

'west' ou 'W' : au milieu à gauche. 

'northwest' ou 'NW' : en haut à gauche. 

'southeast' ou 'SE' : en bas à droite. 

'southwest' ou 'SW' : en bas à gauche. 

Les emplacements extérieurs sont aussi pris en charge : 'northoutside', 'southoutside', 'eastoutside', 'westoutside', 'northeastoutside', 'northwestoutside', 'southeastoutside', 'southwestoutside' et 'bestoutside'. 

Voir [proprietes de legend](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.legend.properties.md) pour la liste complète des propriétés.

## 💡 Exemples



```matlab
f = figure();
x = linspace(0, 10);
y1 = sin(x);
y2 = cos(x);
ax = gca();
plot(ax, x, y1, 'DisplayName', 'sin(x)');
hold(ax, 'on');
plot(ax, x, y2, 'DisplayName', 'cos(x)');
legend(ax, 'Location', 'N')
```
<img src="legend.svg" align="middle"/>


```matlab
f = figure();
x = 1:5;
plot(x, x);
hold on
plot(x, x .^ 2);
lgd = legend({'linear'; 'quadratic'}, 'NumColumns', 2);
title(lgd, 'Curves')
```


## 🔗 Voir aussi

[proprietes de legend](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.legend.properties.md), [title](../../../graphics/3_labels_styling/4_labels_annotations/title.md), [text](../../../graphics/3_labels_styling/4_labels_annotations/text.md), [plot](../../../graphics/1_plots/1_line_plots/plot.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
