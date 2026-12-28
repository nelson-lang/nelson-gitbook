#import "../../nelson_help.typ": *

= piechart <graphics:1_plots.6_discrete_data_plots.piechart>

Objet graphique en secteurs.

== Syntaxe

- #raw("piechart(data)");
- #raw("piechart(data, names)");
- #raw("piechart(fig, ...)");
- #raw("piechart(..., propertyName, propertyValue)");
- #raw("p = piechart(...)");

== Argument d'entrée

/ data: Vecteur numérique des valeurs des secteurs. Les valeurs négatives, infinies et NaN sont ignorées pour l'affichage.
/ names: Tableau de chaînes, chaîne de caractères ou cellule de chaînes utilisée comme noms des secteurs.
/ fig: Figure parente.
/ propertyName: Nom de propriété du graphique.
/ propertyValue: Valeur assignée à la propriété nommée.

== Argument de sortie

/ p: Objet graphique piechart.

== Description

#strong[piechart(data)]; crée un objet graphique en secteurs dans la figure courante.

 L'objet expose les propriétés de données, étiquettes, couleurs, traits, police, légende, visibilité, disposition et ordre d'affichage. Les valeurs affichées sont recalculées quand les données ou les propriétés d'affichage changent.

 #strong[FaceColor]; peut valoir #strong[flat];, #strong[none]; ou une couleur RGB. #strong[FaceAlpha];, #strong[EdgeColor]; et #strong[LineWidth]; modifient le rendu des secteurs. #strong[Proportions];, #strong[CategoryCounts];, #strong[WedgeDisplayData]; et #strong[WedgeDisplayNames]; sont des propriétés dérivées en lecture seule.

 Voir #nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.piechart.properties>)[proprietes de piechart]; pour la liste complète des propriétés.


== Exemples

Graphique en secteurs avec étiquettes en pourcentage.

``````matlab
figure('Color', [1 1 1]);
p = piechart([1 2 3 4]);
``````


#align(center)[#image("piechart_1.svg")]
Secteurs nommés avec légende.

``````matlab
figure('Color', [1 1 1]);
p = piechart([4 3 2], ["A", "B", "C"], 'LegendVisible', 'on', ...
  'LegendTitle', 'Names', 'FaceAlpha', 0.7);
``````


#align(center)[#image("piechart_2.svg")]
Secteurs sans remplissage.

``````matlab
figure('Color', [1 1 1]);
p = piechart([3 2 1], 'FaceColor', 'none', 'EdgeColor', [0 0 0], ...
  'LineWidth', 2);
``````


#align(center)[#image("piechart_3.svg")]

== Voir aussi

#nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.piechart.properties>)[proprietes de piechart];, #nlink(<graphics:1_plots.6_discrete_data_plots.donutchart>)[donutchart];, #nlink(<graphics:1_plots.6_discrete_data_plots.pie>)[pie];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
