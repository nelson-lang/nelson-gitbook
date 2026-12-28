#import "../../nelson_help.typ": *

= imref2d <image_processing:3_geometry_registration_3d.6_geometric_transforms.imref2d>

Crée une structure de référence spatiale 2-D.

== Syntaxe

- #raw("R = imref2d()");
- #raw("R = imref2d(imageSize)");
- #raw("R = imref2d(imageSize, pixelExtentInWorldX, pixelExtentInWorldY)");
- #raw("R = imref2d(imageSize, xWorldLimits, yWorldLimits)");

== Argument d'entrée

/ imageSize: Vecteur d'entiers positifs qui définit la taille de l'image en lignes et colonnes.
/ pixelExtentInWorldX, pixelExtentInWorldY: Pas de pixel scalaires positifs et finis en coordonnées monde.
/ xWorldLimits: Deux valeurs finies croissantes qui définissent les limites monde selon les colonnes.
/ yWorldLimits: Deux valeurs finies croissantes qui définissent les limites monde selon les lignes.

== Argument de sortie

/ R: Structure de référence spatiale 2-D avec taille d'image, limites intrinseques, limites monde, étendues monde et pas de pixel.

== Description

Crée une structure de référence spatiale 2-D avec taille d image, limites monde, limites intrinseques, étendues monde et pas de pixel. La structure peut être utilisée comme valeur OutputView pour imwarp ou comme référence source dans imwarp.


== Exemples

Transformer une image dans une vue référencée plus grande

``````matlab
I=zeros(48,48); I(16:32,16:32)=1;
R=imref2d([60 72],[0.5 72.5],[0.5 60.5]);
J=imwarp(I,affine2d([1 0 0;0 1 0;12 8 1]),'nearest','OutputView',R);
figure; subplot(1,2,1); imagesc(I); title('Input');
subplot(1,2,2); imagesc(J); title('Referenced');
``````


#align(center)[#image("imref2d_1.png")]
Créer une référence depuis les pas de pixel

``````matlab
R = imref2d([2 3], 2, 3);
R.XWorldLimits
R.YWorldLimits
``````


== Voir aussi

#nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.imref3d>)[imref3d];, #nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.imwarp>)[imwarp];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
