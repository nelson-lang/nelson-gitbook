#import "../../nelson_help.typ": *

= imcrop <image_processing:3_geometry_registration_3d.6_geometric_transforms.imcrop>

Rogne une image avec un rectangle.

== Syntaxe

- #raw("J = imcrop(I)");
- #raw("J = imcrop(I, rect)");

== Argument d'entrée

/ I: Image d'entrée en niveaux de gris ou RGB.
/ rect: Rectangle de rognage \[x y width height\] avec largeur et hauteur non négatives.

== Argument de sortie

/ J: Image rognée. Sans rect, l'image d'entrée est renvoyée inchangée.

== Description

Rogne une image avec un rectangle \[x y width height\]. Le rectangle doit être un vecteur numérique a 4 éléments avec une largeur et une hauteur non négatives.


== Exemple

Rogner une image

``````matlab
I=peaks(64);
J=imcrop(I,[16 16 31 31]);
figure; subplot(1,2,1); imagesc(I); title('Input');
subplot(1,2,2); imagesc(J); title('Crop');
``````


#align(center)[#image("imcrop_1.png")]

== Voir aussi

#nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.imresize>)[imresize];, #nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.imrotate>)[imrotate];, #nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.imtranslate>)[imtranslate];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
