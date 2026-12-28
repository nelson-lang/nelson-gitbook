#import "../../nelson_help.typ": *

= getrangefromclass <image_processing:1_image_basics.1_image_types_color.getrangefromclass>

Plage d'affichage par défaut d'une classe d'image.

== Syntaxe

- #raw("range = getrangefromclass(I)");

== Argument d'entrée

/ I: une image numérique ou logique.

== Argument de sortie

/ range: un vecteur double 1 x 2.

== Description

#strong[range \= getrangefromclass(I)]; renvoie #strong[\[0 1\]]; pour les images double, single et logiques, et #strong[\[intmin intmax\]]; de la classe pour les images entières.


== Exemple

``````matlab
getrangefromclass(uint8(1))
getrangefromclass(int16(1))
``````


== Voir aussi

#nlink(<integer:intmax>)[intmax];, #nlink(<integer:intmin>)[intmin];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
