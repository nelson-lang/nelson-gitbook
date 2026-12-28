#import "../../nelson_help.typ": *

= padarray <image_processing:1_image_basics.3_filtering_edges.padarray>

Ajoute des marges a un tableau pour le filtrage ou la morphologie.

== Syntaxe

- #raw("B = padarray(A, padSize)");
- #raw("B = padarray(A, padSize, method)");
- #raw("B = padarray(A, padSize, method, direction)");

== Argument d'entrée

/ A: Image 2-D numérique\/logique ou image RGB à compléter par padding.
/ padSize: Scalaire entier non négatif ou vecteur à deux éléments qui définit le padding en lignes et colonnes.
/ method: Méthode de padding : constante numérique\/logique, replicate, symmetric ou circular.
/ direction: Direction du padding : pre, post ou both. La valeur par défaut est both.

== Argument de sortie

/ B: Image ou tableau complété par padding, avec preservation de la classe d'entrée.

== Description

Ajoute des marges a un tableau pour le filtrage ou la morphologie. Les méthodes prises en charge incluent les constantes numériques, replicate, symmetric et circular. La direction peut être pre, post ou both. Les options textuelles sont insensibles à la casse.


== Exemple

Ajouter des marges a une image

``````matlab
I=eye(32);
P=padarray(I,[8 12],'replicate');
figure; subplot(1,2,1); imagesc(I); g=linspace(0,1,64)'; colormap([g g g]); title('Input');
subplot(1,2,2); imagesc(P); g=linspace(0,1,64)'; colormap([g g g]); title('Padded');
``````


#align(center)[#image("padarray_1.png")]

== Voir aussi

#nlink(<image_processing:1_image_basics.3_filtering_edges.imfilter>)[imfilter];, #nlink(<image_processing:1_image_basics.3_filtering_edges.medfilt2>)[medfilt2];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
