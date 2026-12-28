#import "nelson_help.typ": *

= disp <dictionary:disp>

Affiche un dictionnaire.

== Syntaxe

- #raw("disp(d)");

== Argument d'entrée

/ d: scalaire : objet dictionnaire.

== Description

#strong[disp(d)]; affiche un résume du dictionnaire #strong[d];, avec les types des clés et des valeurs, le nombre d'entrées et les paires clé-valeur visibles.

 Les dictionnaires non configurés et les dictionnaires configurés sans entrée sont affichés avec des messages de résume dédiés.


== Exemple

``````matlab
d = dictionary(["one", "two"], [1, 2]);
disp(d)
``````


== Voir aussi

#nlink(<dictionary:dictionary>)[dictionary];, #nlink(<display_format:disp>)[disp];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [affichage classdef de dictionary],
)

// Auteur: Allan CORNET
