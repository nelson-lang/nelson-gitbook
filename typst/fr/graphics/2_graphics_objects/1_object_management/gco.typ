#import "../../nelson_help.typ": *

= gco <graphics:2_graphics_objects.1_object_management.gco>

Objet courant de la figure courante.

== Syntaxe

- #raw("h = gco()");

== Argument de sortie

/ h: un objet graphique : l'objet courant, ou \[\] s'il n'y en a pas.

== Description

#strong[h \= gco()]; retourne la propriété #strong[CurrentObject]; de la figure courante, c'est-à-dire le dernier objet sur lequel l'utilisateur a cliqué dans cette figure.

 Créer un objet n'en fait pas l'objet courant. La propriété peut aussi être modifiée directement, par exemple #strong[f.CurrentObject \= h];.

 #strong[gco]; ne crée jamais de figure. Elle retourne une matrice vide (\[\]) lorsqu'aucune figure n'existe, lorsque la figure courante n'a pas d'objet courant, lorsque cet objet a été supprimé ou lorsque sa propriété #strong[HandleVisibility]; ne vaut pas 'on'.


== Exemple

``````matlab
f = figure('Visible', 'off');
ax = axes(f);
l = plot(ax, 1:10);
isempty(gco())
f.CurrentObject = l;
isequal(gco(), l)
``````


== Voir aussi

#nlink(<graphics:2_graphics_objects.1_object_management.gcf>)[gcf];, #nlink(<graphics:2_graphics_objects.1_object_management.gca>)[gca];, #nlink(<graphics:2_graphics_objects.1_object_management.gcbo>)[gcbo];, #nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.figure.properties>)[propriétés de figure];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
