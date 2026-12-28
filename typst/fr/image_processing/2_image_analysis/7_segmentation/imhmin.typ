#import "../../nelson_help.typ": *

= imhmin <image_processing:2_image_analysis.7_segmentation.imhmin>

Supprime les minima peu profonds avec la transformation h-minima.

== Syntaxe

- #raw("J = imhmin(I, h)");
- #raw("J = imhmin(I, h, conn)");

== Argument d'entrée

/ I: Image 2-D réelle finie.
/ h: Hauteur finie non négative utilisée pour supprimer les minima peu profonds.
/ conn: Connectivité, soit 4, 8, ou une matrice 3-by-3 équivalente.

== Argument de sortie

/ J: Image après suppression h-minima.

== Description

imhmin calcule la transformation h-minima par reconstruction en niveaux de gris par erosion de I+h sous I. Cette fonction aide à supprimer les minima peu profonds avant l'extraction de marqueurs ou une segmentation watershed.


== Exemple

Supprimer un minimum peu profond

``````matlab
I=[5 5 5;5 2 5;5 5 5];
J=imhmin(I,2);
figure; subplot(1,2,1); imagesc(I); title('Entree');
subplot(1,2,2); imagesc(J); title('h-minima');
``````


#align(center)[#image("imhmin_1.png")]

== Voir aussi

#nlink(<image_processing:2_image_analysis.7_segmentation.imextendedmin>)[imextendedmin];, #nlink(<image_processing:2_image_analysis.7_segmentation.imregionalmin>)[imregionalmin];, #nlink(<image_processing:2_image_analysis.7_segmentation.watershed>)[watershed];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
