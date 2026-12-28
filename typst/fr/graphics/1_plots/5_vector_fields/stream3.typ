#import "../../nelson_help.typ": *

= stream3 <graphics:1_plots.5_vector_fields.stream3>

Calculer les sommets de lignes de courant 3-D depuis un champ vectoriel.

== Syntaxe

- #raw("vertices = stream3(U, V, W, startx, starty, startz)");
- #raw("vertices = stream3(X, Y, Z, U, V, W, startx, starty, startz)");
- #raw("vertices = stream3(..., options)");

== Description

#strong[stream3]; suit un champ vectoriel 3-D depuis chaque point de départ et rend les sommets par lesquels il est passé. Rien n'est tracé : passer le résultat a #strong[streamline]; pour le voir.

 Le résultat est un tableau de cellules avec une entrée par point de départ, chacune un tableau N-by-3 de coordonnées #strong[\[x, y, z\]]; dont la première ligne est le point de départ lui-même. Un point de départ hors du champ donne une entrée vide ; un point de départ que le champ ne déplace pas garde son unique sommet.

 Sans #strong[X];, #strong[Y]; ni #strong[Z]; le champ est indexé à partir de 1.

 L'entrée optionnelle #strong[options]; vaut #strong[\[stepsize\]]; ou #strong[\[stepsize, maxvert\]];. #strong[stepsize]; se compte en cellules de grille et vaut 0.1 par défaut. #strong[maxvert]; est le nombre maximal de sommets à produire, point de départ compris, et vaut 500 par défaut.


== Exemple

Tracer une spirale ascendante dans un champ tournant.

``````matlab
[x, y, z] = meshgrid(-2:0.5:2, -2:0.5:2, -2:0.5:2);
vertices = stream3(x, y, z, -y, x, 0.2 * ones(size(x)), 1, 0, -2);
streamline(vertices);
``````


#align(center)[#image("stream3_1.svg")]

== Voir aussi

#nlink(<graphics:1_plots.5_vector_fields.stream2>)[stream2];, #nlink(<graphics:1_plots.5_vector_fields.streamline>)[streamline];, #nlink(<graphics:1_plots.5_vector_fields.coneplot>)[coneplot];.
