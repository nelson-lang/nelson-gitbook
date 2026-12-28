#import "../../nelson_help.typ": *

= bwselect <image_processing:2_image_analysis.5_regions_boundaries.bwselect>

Sélectionne des objets binaires connexes.

== Syntaxe

- #raw("BW2 = bwselect(BW, c, r)");
- #raw("BW2 = bwselect(BW, c, r, conn)");
- #raw("[BW2, idx] = bwselect(BW, c, r, conn)");

== Argument d'entrée

/ BW: Image binaire d'entrée. Les valeurs non nulles sont traitées comme true.
/ c: Coordonnées de colonnes des points de requête.
/ r: Coordonnées de lignes des points de requête.
/ conn: Connectivité, 4 ou 8.

== Argument de sortie

/ BW2: Image logique contenant les composantes connexes sélectionnées.
/ idx: Indices linéaires des pixels true dans BW2.

== Description

Sélectionne les composantes connexes d une image binaire 2-D qui contiennent au moins un point de requête. Les coordonnées sont passées sous forme de colonnes c et lignes r. Les connectivités prises en charge sont 4 et 8.


== Exemple

Sélectionner un objet dans une image binaire

``````matlab
BW=false(64,64); BW(10:26,8:24)=true; BW(36:56,38:58)=true;
BW2=bwselect(BW, 16, 18, 8);
figure; subplot(1,2,1); imagesc(BW); title('Input');
subplot(1,2,2); imagesc(BW2); title('Selected');
``````


#align(center)[#image("bwselect_1.png")]

== Voir aussi

#nlink(<image_processing:2_image_analysis.5_regions_boundaries.bwlabel>)[bwlabel];, #nlink(<image_processing:2_image_analysis.5_regions_boundaries.bwconncomp>)[bwconncomp];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
