#import "../../nelson_help.typ": *

= grayconnected <image_processing:2_image_analysis.7_segmentation.grayconnected>

Sélectionne une région en niveaux de gris connectée depuis un pixel germe.

== Syntaxe

- #raw("BW = grayconnected(I, row, col)");
- #raw("BW = grayconnected(I, row, col, tolerance)");
- #raw("BW = grayconnected(I, row, col, tolerance, conn)");

== Argument d'entrée

/ I: Image 2-D numérique ou logique, réelle et finie.
/ row: Indice de ligne du germe.
/ col: Indice de colonne du germe.
/ tolerance: Tolérance non négative en unités d'intensité normalisée. La valeur par défaut est 0.32.
/ conn: Connectivité, soit 4, 8, ou une matrice 3-by-3 équivalente. La valeur par défaut est 8.

== Argument de sortie

/ BW: Masque logique contenant les pixels connectés dont l'intensité reste dans la tolérance autour du germe.

== Description

grayconnected fait croître une région connectée depuis un pixel germe. Un pixel est inclus lorsque son intensité normalisée diffère de celle du germe d'au plus la tolérance et qu'il est connecté au germe par des pixels inclus.

 Les entrées entières et logiques sont converties en valeurs double précision normalisées pour la comparaison de tolérance. La sortie est toujours logique.


== Exemple

Faire croître une région en niveaux de gris depuis un pixel germe

``````matlab
[X,Y]=meshgrid(linspace(-1,1,96),linspace(-1,1,64));
I=0.2+0.6*exp(-6*((X+0.25).^2+Y.^2))+0.15*exp(-24*((X-0.45).^2+Y.^2));
BW=grayconnected(I,32,38,0.12,8);
figure; subplot(1,2,1); imagesc(I); title('Entree');
subplot(1,2,2); imagesc(BW); title('Region connectee');
``````


#align(center)[#image("grayconnected_1.png")]

== Voir aussi

#nlink(<image_processing:2_image_analysis.5_regions_boundaries.bwselect>)[bwselect];, #nlink(<image_processing:2_image_analysis.7_segmentation.imregionalmin>)[imregionalmin];, #nlink(<image_processing:2_image_analysis.7_segmentation.watershed>)[watershed];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
