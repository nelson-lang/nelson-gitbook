#import "../../nelson_help.typ": *

= regionprops <image_processing:2_image_analysis.5_regions_boundaries.regionprops>

Mesure les propriétés de regions d image.

== Syntaxe

- #raw("stats = regionprops(BW)");
- #raw("stats = regionprops(CC, properties)");
- #raw("stats = regionprops(L, properties)");
- #raw("stats = regionprops(regions, I, properties)");

== Argument d'entrée

/ BW: Image binaire dont les composantes connexes définissent les regions.
/ CC: Structure de composantes connexes renvoyée par bwconncomp.
/ L: Matrice d'étiquettes entières positives ou nulles.
/ I: Image d'intensité en niveaux de gris optionnelle de même taille pour les mesures d'intensité.
/ properties: Nom de propriété, cell array de noms de propriétés, ou 'all'\/'basic'.

== Argument de sortie

/ stats: Tableau de structures contenant un élément par région mesurée.

== Description

Mesure les propriétés de regions d image. Les images binaires utilisent les composantes connexes, les matrices de labels numériques 2-D avec entiers positifs ou nuls utilisent une région par label positif, et les structures de composantes connexes peuvent être passées directement. Les propriétés prises en charge incluent Area, Centroid, BoundingBox, PixelIdxList, PixelList, Image, SubarrayIdx, Extent, EquivDiameter, Perimeter, Orientation, MajorAxisLength, MinorAxisLength, Eccentricity, ConvexHull, ConvexImage, ConvexArea, Solidity et les mesures d intensité quand une image d intensité grayscale de même taille est fournie.


== Exemples

Calculer les centroïdes et les mesures de regions

``````matlab
BW=false(10,12); BW(2:4,2:5)=true; BW(7:9,8:10)=true;
S=regionprops(BW,'Area','BoundingBox','Centroid');
L=bwlabel(BW);
figure; imagesc(L); title('Measured regions');
``````


#align(center)[#image("regionprops_1.png")]
Mesurer les valeurs d intensité dans les regions

``````matlab
BW = logical([1 0 0 1; 1 0 0 0; 0 0 1 1]);
I = [10 0 0 2; 20 0 0 0; 0 0 30 40];
S = regionprops(BW, I, 'Area', 'PixelValues', 'WeightedCentroid', 'Extent')
``````


== Voir aussi

#nlink(<image_processing:2_image_analysis.5_regions_boundaries.bwlabel>)[bwlabel];, #nlink(<image_processing:2_image_analysis.5_regions_boundaries.bwconncomp>)[bwconncomp];, #nlink(<image_processing:2_image_analysis.5_regions_boundaries.labelmatrix>)[labelmatrix];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
