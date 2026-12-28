#import "nelson_help.typ": *

= inpolygon <geometry:inpolygon>

Points à l'intérieur ou sur le bord d'un polygone.

== Syntaxe

- #raw("in = inpolygon(xq, yq, xv, yv)");
- #raw("[in, on] = inpolygon(xq, yq, xv, yv)");

== Argument d'entrée

/ xq, yq: coordonnées des points testés : tableaux de même taille.
/ xv, yv: sommets du polygone. #strong[NaN]; sépare plusieurs boucles.

== Argument de sortie

/ in: tableau logique : #strong[true]; pour les points à l'intérieur ou sur le bord.
/ on: tableau logique : #strong[true]; pour les points sur le bord.

== Description

#strong[\[in, on\] \= inpolygon(xq, yq, xv, yv)]; teste chaque point par rapport au polygone. Le polygone est fermé automatiquement.

 Les boucles séparées par #strong[NaN]; sont combinées avec la règle pair-impair, donc une boucle à l'intérieur d'une autre fait un trou.


== Exemple

``````matlab
xv = [0 1 1 0];
yv = [0 0 1 1];
[in, on] = inpolygon([0.5 2 1], [0.5 2 0.5], xv, yv)
``````


== Voir aussi

#nlink(<geometry:polyarea>)[polyarea];, #nlink(<geometry:polyshape>)[polyshape];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
