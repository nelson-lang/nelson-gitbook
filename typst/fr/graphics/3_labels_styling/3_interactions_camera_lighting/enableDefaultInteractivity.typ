#import "../../nelson_help.typ": *

= enableDefaultInteractivity <graphics:3_labels_styling.3_interactions_camera_lighting.enableDefaultInteractivity>

Active les interactions intégrées des axes.

== Syntaxe

- #raw("enableDefaultInteractivity(ax)");

== Argument d'entrée

/ ax: un objet graphique scalaire : un axes.

== Description

#strong[enableDefaultInteractivity(ax)]; réactive les interactions intégrées des axes #strong[ax]; après qu'elles ont été désactivées avec #strong[disableDefaultInteractivity];.

 Avec les interactions intégrées activées, glisser le curseur sur les axes déplace le contenu (ou le fait pivoter pour une vue 3-D) et la molette zoome.

 C'est l'état par défaut d'un nouvel axes.


== Exemple

``````matlab
plot(1:1000, sin(1:1000))
ax = gca();
disableDefaultInteractivity(ax);
enableDefaultInteractivity(ax);

``````


== Voir aussi

#nlink(<graphics:3_labels_styling.3_interactions_camera_lighting.disableDefaultInteractivity>)[disableDefaultInteractivity];, #nlink(<graphics:3_labels_styling.3_interactions_camera_lighting.pan>)[pan];, #nlink(<graphics:3_labels_styling.3_interactions_camera_lighting.zoom>)[zoom];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
