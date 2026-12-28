#import "../../nelson_help.typ": *

= stretchlim <image_processing:1_image_basics.2_contrast_thresholding.stretchlim>

Détermine les limites pour étirer le contraste.

== Syntaxe

- #raw("limits = stretchlim(I)");
- #raw("limits = stretchlim(I, tol)");

== Argument d'entrée

/ I: Image d'entrée en niveaux de gris ou RGB.
/ tol: Tolérance scalaire ou vecteur de tolérance a deux éléments dans l'intervalle \[0, 1\].

== Argument de sortie

/ limits: Matrice 2-by-N des limites basse et haute du contraste, avec une colonne par canal.

== Description

Détermine les limites pour étirer le contraste.


== Exemple

Étirer le contraste avec des limites calculées

``````matlab
I=0.2+0.6*repmat(linspace(0,1,96),64,1);
limits=stretchlim(I);
J=imadjust(I,limits,[0;1]);
figure; subplot(1,2,1); imagesc(I); g=linspace(0,1,64)'; colormap([g g g]); title('Input');
subplot(1,2,2); imagesc(J); g=linspace(0,1,64)'; colormap([g g g]); title('Adjusted');
``````


#align(center)[#image("stretchlim_1.png")]

== Voir aussi

#nlink(<image_processing:1_image_basics.2_contrast_thresholding.imadjust>)[imadjust];, #nlink(<image_processing:1_image_basics.2_contrast_thresholding.imhist>)[imhist];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
