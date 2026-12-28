#import "../../nelson_help.typ": *

= surfl <graphics:1_plots.7_surfaces_volumes_polygons.surfl>

Afficher une surface éclairée.

== Syntaxe

- #raw("surfl(Z)");
- #raw("surfl(X, Y, Z)");
- #raw("surfl(..., 'light')");
- #raw("surfl(parent, ...)");
- #raw("h = surfl(...)");

== Description

#strong[surfl]; affiche une surface avec une reflectance basée sur l'éclairage stockée dans les données de couleur de la surface.

 #strong[surfl(..., 'light')]; crée une lumière infinie et retourne les handles de la surface et de la lumière.


== Exemple

Surface éclairée.

``````matlab
surfl(peaks(30));
shading interp;
``````


#align(center)[#image("surfl_1.svg")]

== Voir aussi

#nlink(<graphics:1_plots.7_surfaces_volumes_polygons.surf>)[surf];, #nlink(<graphics:3_labels_styling.3_interactions_camera_lighting.light>)[light];.
