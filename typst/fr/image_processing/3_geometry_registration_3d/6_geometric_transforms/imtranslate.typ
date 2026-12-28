#import "../../nelson_help.typ": *

= imtranslate <image_processing:3_geometry_registration_3d.6_geometric_transforms.imtranslate>

Translate une image en 2D.

== Syntaxe

- #raw("J = imtranslate(I, translation)");
- #raw("J = imtranslate(I, translation, method)");
- #raw("J = imtranslate(I, translation, Name, Value)");

== Argument d'entrée

/ I: Image d'entrée en niveaux de gris ou RGB.
/ translation: Vecteur de translation a deux éléments \[x y\].
/ method: Méthode d'interpolation : 'nearest', 'linear', 'bilinear' ou 'cubic'.
/ 'FillValues': Valeur de remplissage utilisée hors de l'image d'entrée.
/ 'Interpolation': Remplacement nomme de la méthode d'interpolation.
/ 'OutputView': Vue de sortie : 'same' ou 'full'.

== Argument de sortie

/ J: Image translatée.

== Description

Translate une image en 2D. Les méthodes d interpolation prises en charge sont nearest, linear, bilinear et cubic. Les noms d options sont insensibles à la casse. OutputView peut valoir same ou full.


== Exemple

Translater une image

``````matlab
I=zeros(64,64); I(20:36,24:40)=1;
J=imtranslate(I,[12 8],'Interpolation','nearest','OutputView','full');
figure; subplot(1,2,1); imagesc(I); g=linspace(0,1,64)'; colormap([g g g]); title('Input');
subplot(1,2,2); imagesc(J); g=linspace(0,1,64)'; colormap([g g g]); title('Translated');
``````


#align(center)[#image("imtranslate_1.png")]

== Voir aussi

#nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.imwarp>)[imwarp];, #nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.imcrop>)[imcrop];, #nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.imresize>)[imresize];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
