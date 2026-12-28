#import "../../nelson_help.typ": *

= imregtform <image_processing:3_geometry_registration_3d.6_geometric_transforms.imregtform>

Estime une transformation de recalage 2-D à partir d'images.

== Syntaxe

- #raw("tform = imregtform(moving, fixed, transformType, optimizer, metric)");
- #raw("tform = imregtform(..., Name, Value)");

== Argument d'entrée

/ moving: Image mobile en niveaux de gris ou RGB.
/ fixed: Image fixe en niveaux de gris ou RGB, de même taille que moving.
/ transformType: Type de transformation : translation, rigid, similarity ou affine. Le mode affine estime translation, rotation, échelles X\/Y indépendantes et cisaillement.
/ optimizer: Structure d'optimiseur créée par imregconfig ou structure compatible.
/ metric: Structure de métrique ou nom de métrique : MeanSquares ou Corrélation.

== Argument de sortie

/ tform: Structure de transformation affine 2-D qui aligne moving vers fixed.

== Description

imregtform estime une transformation de recalage 2-D simple sans dépendance externe. La translation utilise une corrélation de phase. Les modes rigid, similarity et affine utilisent une recherche déterministe en angle, échelle et cisaillement, notée avec la métrique choisie.


== Exemple

Estimer et appliquer un recalage rigide

``````matlab
I=zeros(48,48); I(16:30,20:27)=1;
cx=24.5; cy=24.5; theta=6*pi/180; c=cos(theta); s=sin(theta);
T=[1 0 0;0 1 0;-cx -cy 1]*[c s 0;-s c 0;0 0 1]*[1 0 0;0 1 0;cx cy 1]*[1 0 0;0 1 0;3 -2 1];
J=imwarp(I,T,'linear','OutputView','same');
[optimizer,metric]=imregconfig('monomodal');
optimizer.AngleSearch=10;
tform=imregtform(I,J,'rigid',optimizer,metric);
K=imwarp(I,tform,'linear','OutputView','same');
figure; subplot(1,3,1); imagesc(I); axis image; title('Mobile');
subplot(1,3,2); imagesc(J); axis image; title('Fixe');
subplot(1,3,3); imagesc(K); axis image; title('Recalee');
``````


#align(center)[#image("imregtform_1.png")]

== Voir aussi

#nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.imregconfig>)[imregconfig];, #nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.imregcorr>)[imregcorr];, #nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.imregister>)[imregister];, #nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.imwarp>)[imwarp];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
