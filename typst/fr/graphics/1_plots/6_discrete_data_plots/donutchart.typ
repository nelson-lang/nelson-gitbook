#import "../../nelson_help.typ": *

= donutchart <graphics:1_plots.6_discrete_data_plots.donutchart>

Objet graphique en anneau.

== Syntaxe

- #raw("donutchart(data)");
- #raw("donutchart(data, names)");
- #raw("donutchart(fig, ...)");
- #raw("donutchart(..., propertyName, propertyValue)");
- #raw("d = donutchart(...)");

== Argument d'entrée

/ data: Vecteur numérique des valeurs des secteurs.
/ names: Tableau de chaînes, chaîne de caractères ou cellule de chaînes utilisée comme noms des secteurs.
/ fig: Figure parente.
/ propertyName: Nom de propriété du graphique.
/ propertyValue: Valeur assignée à la propriété nommée.

== Argument de sortie

/ d: Objet graphique donutchart.

== Description

#strong[donutchart(data)]; crée un objet graphique en anneau dans la figure courante.

 #strong[InnerRadius]; contrôle le rayon du trou comme fraction du rayon externe. #strong[CenterLabel]; affiche un texte au centre de l'anneau.

 Voir #nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.donutchart.properties>)[proprietes de donutchart]; pour la liste complète des propriétés.


== Exemples

Graphique en anneau avec texte central.

``````matlab
figure('Color', [1 1 1]);
d = donutchart([4 3 2], ["A", "B", "C"], 'CenterLabel', '9');
``````


#align(center)[#image("donutchart_1.svg")]
Rayon interne et couleurs personnalisés.

``````matlab
figure('Color', [1 1 1]);
d = donutchart([5 4 3 2], 'InnerRadius', 0.35, 'FaceAlpha', 0.75, ...
  'ColorOrder', [0.8 0.2 0.2; 0.2 0.7 0.3; 0.2 0.4 0.8]);
``````


#align(center)[#image("donutchart_2.svg")]

== Voir aussi

#nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.donutchart.properties>)[proprietes de donutchart];, #nlink(<graphics:1_plots.6_discrete_data_plots.piechart>)[piechart];, #nlink(<graphics:1_plots.6_discrete_data_plots.pie>)[pie];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
