#import "../../nelson_help.typ": *

= worldToSubscript <image_processing:3_geometry_registration_3d.6_geometric_transforms.worldToSubscript>

Convertit des coordonnées monde en indices d'image.

== Syntaxe

- #raw("[row, column] = worldToSubscript(R, xWorld, yWorld)");
- #raw("[row, column, plane] = worldToSubscript(R, xWorld, yWorld, zWorld)");

== Argument d'entrée

/ R: Structure de référence spatiale 2-D ou 3-D créée par imref2d ou imref3d.
/ xWorld, yWorld, zWorld: Coordonnées monde. La coordonnée Z est utilisée uniquement avec les références 3-D.

== Argument de sortie

/ row, column, plane: Indices les plus proches. Les points hors de l'image référencée renvoient des indices NaN.

== Description

Convertit les coordonnées monde en indices ligne, colonne et éventuellement plan les plus proches.


== Exemple

Convertir des coordonnées monde en ligne et colonne

``````matlab
R = imref2d([2 3], 2, 3);
[row, column] = worldToSubscript(R, [2 8], [3 6])
``````


== Voir aussi

#nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.worldToIntrinsic>)[worldToIntrinsic];, #nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.sizesMatch>)[sizesMatch];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
