#import "../../nelson_help.typ": *

= imwarp <image_processing:3_geometry_registration_3d.6_geometric_transforms.imwarp>

Transforme une image ou un volume avec une matrice numérique.

== Syntaxe

- #raw("J = imwarp(I, T)");
- #raw("J = imwarp(I, RI, T)");
- #raw("J = imwarp(V, RV, T)");
- #raw("J = imwarp(I, T, method)");
- #raw("J = imwarp(I, T, Name, Value)");
- #raw("[J, R] = imwarp(...)");

== Argument d'entrée

/ I, V: Image 2-D en niveaux de gris, RGB, RGBA, ou volume 3-D.
/ RI, RV: Référence spatiale source optionnelle, imref2d pour les images ou imref3d pour les volumes.
/ T: Matrice de transformation numérique ou structure de transformation affine\/projective.
/ Name, Value: Les options prises en charge sont Interpolation, FillValues et OutputView.

== Argument de sortie

/ J: Image ou volume transformé, avec preservation de la classe pour les classes image courantes.
/ R: Référence spatiale de sortie.

== Description

Transforme une image avec une matrice projective 3-by-3, une matrice affine 2-by-3, ou une structure.

 Une structure imref2d peut être fournie après l image pour définir les coordonnées monde source.

 Les méthodes d interpolation 2-D supportées sont nearest, linear, bilinear et cubic.

 OutputView peut être un vecteur de taille, same, full, ou une structure imref2d.

 FillValues peut être scalaire ou contenir une valeur par canal image, avec des valeurs numériques ou logiques.

 Pour les volumes 3-D, imwarp accepte affine3d ou une matrice affine 4-by-4.

 Les appels 3-D supportent imref3d, l interpolation nearest ou linear, et des FillValues scalaires.


== Exemple

Transformer une image

``````matlab
I=zeros(64,64); I(20:36,24:40)=1;
T=[1 0 0;0 1 0;10 6 1];
J=imwarp(I,T,'Interpolation','nearest');
figure; subplot(1,2,1); imagesc(I); g=linspace(0,1,64)'; colormap([g g g]); title('Input');
subplot(1,2,2); imagesc(J); g=linspace(0,1,64)'; colormap([g g g]); title('Warped');
``````


#align(center)[#image("imwarp_1.png")]

== Voir aussi

#nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.imref3d>)[imref3d];, #nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.affine3d>)[affine3d];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
