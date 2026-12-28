#import "../../nelson_help.typ": *

= bwmorph <image_processing:2_image_analysis.4_morphology.bwmorph>

Applique des opérations morphologiques aux images binaires.

== Syntaxe

- #raw("BW2 = bwmorph(BW, operation)");
- #raw("BW2 = bwmorph(BW, operation, n)");

== Argument d'entrée

/ BW: Image binaire 2-D numérique ou logique. Les valeurs non nulles sont traitées comme true.
/ operation: Nom d opération : 'clean', 'fill', 'majority', 'remove', 'endpoints', 'branchpoints', 'spur', 'bridge', 'thin', 'skel', 'dilate', 'erode', 'open', 'close', 'tophat' ou 'bothat'.
/ n: Nombre d itérations. Il doit être un scalaire entier positif ou nul, ou Inf. La valeur par défaut est 1.

== Argument de sortie

/ BW2: Image logique après application de l opération demandée.

== Description

Applique des opérations morphologiques binaires a une image 2-D.

 Dilate, erode, open, close, tophat et bothat utilisent un voisinage carré 3-by-3.

 Le nombre d itérations n peut être un entier positif ou nul, ou Inf.


== Exemple

Supprimer des extrémités dans une ligne binaire

``````matlab
BW=false(64,64); BW(32,12:52)=true; BW(20:32,32)=true;
BW2=bwmorph(BW,'spur',4);
figure; subplot(1,2,1); imagesc(BW); title('Input');
subplot(1,2,2); imagesc(BW2); title('After spur');
``````


#align(center)[#image("bwmorph_1.png")]

== Voir aussi

#nlink(<image_processing:2_image_analysis.4_morphology.imdilate>)[imdilate];, #nlink(<image_processing:2_image_analysis.4_morphology.imerode>)[imerode];, #nlink(<image_processing:2_image_analysis.4_morphology.bwperim>)[bwperim];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
