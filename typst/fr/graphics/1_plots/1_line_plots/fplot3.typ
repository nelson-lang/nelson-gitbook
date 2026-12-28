#import "../../nelson_help.typ": *

= fplot3 <graphics:1_plots.1_line_plots.fplot3>

Tracer une courbe paramétrique 3-D depuis des handles de fonctions.

== Syntaxe

- #raw("fplot3(xfun, yfun, zfun)");
- #raw("fplot3(xfun, yfun, zfun, tinterval)");
- #raw("fplot3(..., LineSpec)");
- #raw("fplot3(parent, ...)");
- #raw("h = fplot3(...)");

== Argument d'entrée

/ xfun, yfun, zfun: Handles de fonctions évalués sur l'intervalle du paramètre.
/ tinterval: Vecteur fini croissant a deux éléments. La valeur par défaut est \[-5 5\].
/ LineSpec: Spécification de style de ligne, marqueur et couleur.
/ Paires nom-valeur: Propriétés de ligne et de parameterizedfunctionline, dont MeshDensity.

== Argument de sortie

/ h: Objet graphique de ligne de fonction paramétrique.

== Description

#strong[fplot3]; échantillonne trois handles de fonctions sur un intervalle de paramètre et affiche la courbe 3-D obtenue.


== Exemples

Tracer une helice.

``````matlab
fplot3(@(t) cos(t), @(t) sin(t), @(t) t, [0 6*pi]);
``````


#align(center)[#image("fplot3_1.svg")]
Personnaliser le style de ligne.

``````matlab
fplot3(@(t) t, @(t) t.^2, @(t) t.^3, [-2 2], 'r--', 'LineWidth', 2);
``````


#align(center)[#image("fplot3_2.svg")]

== Voir aussi

#nlink(<graphics:1_plots.1_line_plots.fplot>)[fplot];, #nlink(<graphics:1_plots.1_line_plots.plot3>)[plot3];, #nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.parameterizedfunctionline.properties>)[proprietes de parameterizedfunctionline];.
