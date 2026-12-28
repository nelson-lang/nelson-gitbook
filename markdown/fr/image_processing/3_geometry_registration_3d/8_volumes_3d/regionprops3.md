# regionprops3

Mesurer les propriétés de regions de volumes 3-D

## 📝 Syntaxe

- stats = regionprops3(BW)
- stats = regionprops3(CC, properties)
- stats = regionprops3(L, properties)
- stats = regionprops3(regions, V, properties)

## 📥 Argument d'entrée

- regions - Volume logique 3-D, volume de labels entiers non négatifs 3-D, ou structure de composantes connexes issue de bwconncomp.
- V - Volume d'intensité optionnel de même taille que regions.
- properties - Noms de propriétés, 'basic', 'all', ou tableau de cellules de noms de propriétés.

## 📤 Argument de sortie

- stats - Tableau de structures contenant un élément par région.

## 📄 Description


<b>regionprops3</b> mesure les regions connexes de volumes 3-D. Les propriétés géométriques prises en charge incluent Volume, Centroid, BoundingBox, VoxelIdxList, VoxelList, Image, SubarrayIdx, Extent et EquivDiameter. 

Lorsqu'un volume d'intensité est fourni, les propriétés d'intensité prises en charge incluent MeanIntensity, MinIntensity, MaxIntensity, VoxelValues et WeightedCentroid.

## 💡 Exemple

Mesurer des objets dans un volume synthetique et afficher une tranche labellisée.

```matlab
[X, Y, Z] = meshgrid(1:48, 1:48, 1:20);
BW = ((X - 16) .^ 2 + (Y - 18) .^ 2 + (Z - 8) .^ 2) < 6 ^ 2;
BW = BW | (((X - 34) .^ 2 + (Y - 32) .^ 2 + (Z - 14) .^ 2) < 5 ^ 2);
S = regionprops3(BW, 'Volume', 'Centroid', 'BoundingBox');
L = labelmatrix(bwconncomp(BW));
figure;
imagesc(L(:, :, 10));
title('Measured volume regions');
```
<img src="regionprops3_1.png" align="middle"/>


## 🔗 Voir aussi

[bwconncomp](../../../image_processing/2_image_analysis/5_regions_boundaries/bwconncomp.md), [regionprops](../../../image_processing/2_image_analysis/5_regions_boundaries/regionprops.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
