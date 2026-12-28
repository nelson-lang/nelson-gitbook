# piechart

Objet graphique en secteurs.

## 📝 Syntaxe

- piechart(data)
- piechart(data, names)
- piechart(fig, ...)
- piechart(..., propertyName, propertyValue)
- p = piechart(...)

## 📥 Argument d'entrée

- data - Vecteur numérique des valeurs des secteurs. Les valeurs négatives, infinies et NaN sont ignorées pour l'affichage.
- names - Tableau de chaînes, chaîne de caractères ou cellule de chaînes utilisée comme noms des secteurs.
- fig - Figure parente.
- propertyName - Nom de propriété du graphique.
- propertyValue - Valeur assignée à la propriété nommée.

## 📤 Argument de sortie

- p - Objet graphique piechart.

## 📄 Description


<b>piechart(data)</b> crée un objet graphique en secteurs dans la figure courante. 

L'objet expose les propriétés de données, étiquettes, couleurs, traits, police, légende, visibilité, disposition et ordre d'affichage. Les valeurs affichées sont recalculées quand les données ou les propriétés d'affichage changent. 

<b>FaceColor</b> peut valoir <b>flat</b>, <b>none</b> ou une couleur RGB. <b>FaceAlpha</b>, <b>EdgeColor</b> et <b>LineWidth</b> modifient le rendu des secteurs. <b>Proportions</b>, <b>CategoryCounts</b>, <b>WedgeDisplayData</b> et <b>WedgeDisplayNames</b> sont des propriétés dérivées en lecture seule. 

Voir [proprietes de piechart](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.piechart.properties.md) pour la liste complète des propriétés.

## 💡 Exemples

Graphique en secteurs avec étiquettes en pourcentage.

```matlab
figure('Color', [1 1 1]);
p = piechart([1 2 3 4]);
```
<img src="piechart_1.svg" align="middle"/>
Secteurs nommés avec légende.

```matlab
figure('Color', [1 1 1]);
p = piechart([4 3 2], ["A", "B", "C"], 'LegendVisible', 'on', ...
  'LegendTitle', 'Names', 'FaceAlpha', 0.7);
```
<img src="piechart_2.svg" align="middle"/>
Secteurs sans remplissage.

```matlab
figure('Color', [1 1 1]);
p = piechart([3 2 1], 'FaceColor', 'none', 'EdgeColor', [0 0 0], ...
  'LineWidth', 2);
```
<img src="piechart_3.svg" align="middle"/>


## 🔗 Voir aussi

[proprietes de piechart](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.piechart.properties.md), [donutchart](../../../graphics/1_plots/6_discrete_data_plots/donutchart.md), [pie](../../../graphics/1_plots/6_discrete_data_plots/pie.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
