#import "../../nelson_help.typ": *

= cornermetric <image_processing:2_image_analysis.9_feature_detection.cornermetric>

Calcule une métrique de force de coin.

== Syntaxe

- #raw("C = cornermetric(I)");
- #raw("C = cornermetric(I, method)");
- #raw("C = cornermetric(..., Name, Value)");

== Argument d'entrée

/ I: Image d'entrée en niveaux de gris ou RGB.
/ method: Méthode de métrique de coin : Harris ou Minimum Eigenvalue.

== Argument de sortie

/ C: Image de métrique de coin.

== Description

cornermetric calcule une réponse de coins 2-D à partir des gradients d'image lisses par une fenêtre gaussienne. Les options prises en charge sont FilterSize et SensitivityFactor.


== Exemple

Afficher une métrique de coins Harris

``````matlab
I=zeros(64,64); I(18:46,18:46)=1;
C=cornermetric(I);
figure; subplot(1,2,1); imagesc(I); axis image; title('Image');
subplot(1,2,2); imagesc(C); axis image; title('Metrique');
``````


#align(center)[#image("cornermetric_1.png")]

== Voir aussi

#nlink(<image_processing:2_image_analysis.9_feature_detection.detectHarrisFeatures>)[detectHarrisFeatures];, #nlink(<image_processing:2_image_analysis.9_feature_detection.detectFASTFeatures>)[detectFASTFeatures];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
