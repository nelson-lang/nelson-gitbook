#import "../../nelson_help.typ": *

= worldToIntrinsic <image_processing:3_geometry_registration_3d.6_geometric_transforms.worldToIntrinsic>

Convertit des coordonnées monde en coordonnées intrinseques.

== Syntaxe

- #raw("[xIntrinsic, yIntrinsic] = worldToIntrinsic(R, xWorld, yWorld)");
- #raw("[xIntrinsic, yIntrinsic, zIntrinsic] = worldToIntrinsic(R, xWorld, yWorld, zWorld)");

== Argument d'entrée

/ R: Structure de référence spatiale 2-D ou 3-D créée par imref2d ou imref3d.
/ xWorld, yWorld, zWorld: Coordonnées monde. La coordonnée Z est utilisée uniquement avec les références 3-D.

== Argument de sortie

/ xIntrinsic, yIntrinsic, zIntrinsic: Coordonnées intrinseques correspondant aux coordonnées monde.

== Description

Convertit les coordonnées monde en coordonnées intrinseques. Les coordonnées hors limites sont extrapolées.


== Exemple

Convertir des coordonnées monde 2-D

``````matlab
R = imref2d([2 3], 2, 3);
[xIntrinsic, yIntrinsic] = worldToIntrinsic(R, [2 6], [3 6])
``````


== Voir aussi

#nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.intrinsicToWorld>)[intrinsicToWorld];, #nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.worldToSubscript>)[worldToSubscript];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
