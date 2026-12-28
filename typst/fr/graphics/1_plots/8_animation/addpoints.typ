#import "../../nelson_help.typ": *

= addpoints <graphics:1_plots.8_animation.addpoints>

Ajouter des points a une ligne animée.

== Syntaxe

- #raw("addpoints(an, x, y)");
- #raw("addpoints(an, x, y, z)");

== Argument d'entrée

/ an: objet graphique animatedline.
/ x, y, z: coordonnées numériques avec le même nombre d'éléments.

== Description

#strong[addpoints]; ajoute des coordonnées a une ligne animée et rafraîchit la figure parente.

 Si #strong[z]; est omis, des coordonnées z nulles sont stockées.

 La propriété #strong[MaximumNumPoints]; limite les coordonnées stockées et conserve les points les plus récents.


== Exemple

``````matlab
an = animatedline('MaximumNumPoints', 50);
x = linspace(0, 4*pi, 200);
addpoints(an, x, sin(x));
drawnow
``````


== Voir aussi

#nlink(<graphics:1_plots.8_animation.animatedline>)[animatedline];, #nlink(<graphics:1_plots.8_animation.clearpoints>)[clearpoints];, #nlink(<graphics:1_plots.8_animation.getpoints>)[getpoints];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
