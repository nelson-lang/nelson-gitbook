#import "../../nelson_help.typ": *

= getpixelposition <graphics:2_graphics_objects.1_object_management.getpixelposition>

Position d'un objet graphique en pixels.

== Syntaxe

- #raw("position = getpixelposition(h)");
- #raw("position = getpixelposition(h, recursive)");

== Argument d'entrée

/ h: un objet graphique scalaire, ou le numéro d'une figure.
/ recursive: un scalaire logique : false (par défaut) pour une position relative au parent, true pour une position relative à la figure.

== Argument de sortie

/ position: un vecteur double 1x4 \[gauche bas largeur hauteur\] en pixels.

== Description

#strong[position \= getpixelposition(h)]; renvoie la #strong[Position]; de #strong[h]; convertie en pixels, quelles que soient ses #strong[Units];. La position est relative au parent de #strong[h];, et le premier pixel du parent vaut 1. L'objet n'est pas modifié.

 #strong[position \= getpixelposition(h, true)]; renvoie la position relative à la figure qui contient #strong[h]; : pour chaque conteneur entre #strong[h]; et la figure, ses valeurs gauche et bas (comptées à partir de 1) et l'épaisseur de sa bordure et de son titre sont ajoutées.

 Pour une figure, la position est relative à l'écran.

 Un objet sans #strong[Position]; à quatre éléments exprimée dans #strong[Units]; (une ligne, un texte, la racine) et une entrée vide renvoient \[0 0 0 0\].

 L'unité #strong['characters']; est une cellule de 7 par 15 points (28\/3 par 20 pixels), quelle que soit la police de l'objet.


== Exemple

``````matlab
f = figure('Visible', 'off', 'Position', [100 100 500 400]);
p = uipanel(f, 'Units', 'normalized', 'Position', [0.1 0.2 0.5 0.25]);
b = uicontrol(p, 'Units', 'pixels', 'Position', [10 12 60 20]);
getpixelposition(p)
getpixelposition(b)
getpixelposition(b, true)
close(f);
``````


== Voir aussi

#nlink(<graphics:2_graphics_objects.1_object_management.setpixelposition>)[setpixelposition];, #nlink(<graphics:2_graphics_objects.1_object_management.ancestor>)[ancestor];, #nlink(<graphics:2_graphics_objects.1_object_management.figure>)[figure];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uipanel>)[uipanel];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
