#import "../../nelson_help.typ": *

= imref3d <image_processing:3_geometry_registration_3d.6_geometric_transforms.imref3d>

Crée une structure de référence spatiale 3-D.

== Syntaxe

- #raw("R = imref3d()");
- #raw("R = imref3d(imageSize)");
- #raw("R = imref3d(imageSize, pixelExtentInWorldX, pixelExtentInWorldY, pixelExtentInWorldZ)");
- #raw("R = imref3d(imageSize, xWorldLimits, yWorldLimits, zWorldLimits)");

== Argument d'entrée

/ imageSize: Vecteur d'entiers positifs qui définit la taille du volume en lignes, colonnes et plans.
/ pixelExtentInWorldX, pixelExtentInWorldY, pixelExtentInWorldZ: Tailles de voxel scalaires positives et finies en coordonnées monde.
/ xWorldLimits: Deux valeurs finies croissantes qui définissent les limites monde selon les colonnes.
/ yWorldLimits: Deux valeurs finies croissantes qui définissent les limites monde selon les lignes.
/ zWorldLimits: Deux valeurs finies croissantes qui définissent les limites monde selon les plans.

== Argument de sortie

/ R: Structure de référence spatiale 3-D avec taille d'image, limites intrinseques, limites monde, étendues monde et tailles de voxels.

== Description

Crée une structure de référence spatiale 3-D avec taille d'image, limites monde, limites intrinseques, étendues monde et tailles de voxels.


== Exemples

Créer une grille de volume référencée

``````matlab
R = imref3d([32 40 12], [0.5 40.5], [0.5 32.5], [10.5 22.5]);
R.PixelExtentInWorldZ
``````

Créer une référence de volume depuis les tailles de voxel

``````matlab
R = imref3d([2 3 4], 2, 3, 4);
R.XWorldLimits
R.YWorldLimits
R.ZWorldLimits
``````


== Voir aussi

#nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.imref2d>)[imref2d];, #nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.affine3d>)[affine3d];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
