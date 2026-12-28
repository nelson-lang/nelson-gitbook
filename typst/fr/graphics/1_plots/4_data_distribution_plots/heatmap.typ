#import "../../nelson_help.typ": *

= heatmap <graphics:1_plots.4_data_distribution_plots.heatmap>

Créer une carte de chaleur depuis une matrice numérique ou une table.

== Syntaxe

- #raw("heatmap(C)");
- #raw("heatmap(xvalues, yvalues, C)");
- #raw("heatmap(tbl, xvar, yvar)");
- #raw("heatmap(tbl, xvar, yvar, 'ColorVariable', cvar)");
- #raw("heatmap(parent, ...)");
- #raw("heatmap(..., propertyName, propertyValue)");
- #raw("h = heatmap(...)");

== Argument d'entrée

/ C: Matrice numérique utilisée comme données de couleur.
/ xvalues: Étiquettes des colonnes : cellule de chaînes, string, caractères ou vecteur numérique.
/ yvalues: Étiquettes des lignes : cellule de chaînes, string, caractères ou vecteur numérique.
/ tbl: Table source utilisée pour calculer les valeurs de couleur.
/ xvar: Variable de table utilisée pour les catégories x.
/ yvar: Variable de table utilisée pour les catégories y.
/ cvar: Variable de table numérique moyennée pour chaque paire de catégories x\/y.
/ parent: Parent : figure, uifigure, uipanel, uitab, uibuttongroup, uigridlayout ou tiledlayout. Il peut aussi être donné par la paire nom\/valeur #strong[Parent];.
/ propertyName: Nom de propriété pris en charge.
/ propertyValue: Valeur de propriété.

== Argument de sortie

/ h: Objet graphique heatmap contenant l'image, la grille, les étiquettes et l'état de la barre de couleurs.

== Description

#strong[heatmap]; affiche une matrice numérique sous forme d'image avec couleurs mises à l'échelle et étiquettes de lignes et colonnes. Pour une table, les catégories sont triées et les données de couleur sont agrégées par paire de catégories.

 Le diagramme prend la place de l'axes courant de #strong[parent]; (ou du diagramme tracé auparavant), avec sa légende et sa barre de couleurs ; les autres enfants du conteneur sont conservés. Sans axes, un nouvel axes est créé, dans la tuile suivante pour un tiledlayout. La figure courante n'est pas modifiée. Un axes ou un groupe n'est pas un parent valide.

 Le diagramme est un enfant de ce conteneur : c'est lui que renvoient #strong[Children];, #strong[allchild];, #strong[findobj];, #strong[gca]; et la propriété #strong[CurrentAxes]; de la figure, et sa propriété #strong[Parent]; est le conteneur. Affecter #strong[Parent]; déplace le diagramme, affecter #strong[Position];, #strong[InnerPosition];, #strong[OuterPosition]; ou #strong[Units]; le place, et #strong[delete]; le supprime avec sa barre de couleurs. L'axes qui dessine le diagramme n'est pas listé ; c'est le champ #strong[Axes]; de #strong[UserData];.

 Sur un heatmap, #strong[title];, #strong[xlabel];, #strong[ylabel];, #strong[grid];, #strong[colormap];, #strong[clim]; et #strong[colorbar]; modifient la propriété correspondante du diagramme. #strong[hold];, #strong[axis];, #strong[cla];, #strong[legend];, #strong[line]; et #strong[text]; ne sont pas pris en charge, et un heatmap ne peut pas être ajouté à un axes maintenu par hold. Un nouveau tracé ou #strong[subplot]; prend la place du diagramme.

 Avec #strong[heatmap(tbl, xvar, yvar)];, les données de couleur contiennent les comptages et #strong[ColorMethod]; vaut #strong[count];. Avec #strong[ColorVariable];, les données de couleur contiennent les moyennes et #strong[ColorMethod]; vaut #strong[mean];.

 Cette implémentation retourne un objet graphique #strong[heatmap];. Le champ #strong[UserData]; de l'objet contient #strong[ChartType];, #strong[Axes];, #strong[Image];, #strong[Grid];, #strong[CellLabels];, #strong[Colorbar];, #strong[XData];, #strong[YData];, #strong[ColorData];, #strong[SourceTable];, #strong[XVariable];, #strong[YVariable];, #strong[ColorVariable];, #strong[ColorMethod]; et #strong[Options];.

 Les propriétés name\/value prises en charge sont #strong[Title];, #strong[XLabel];, #strong[YLabel];, #strong[SourceTable];, #strong[XVariable];, #strong[YVariable];, #strong[ColorVariable];, #strong[ColorMethod];, #strong[XData];, #strong[YData];, #strong[XDisplayLabels];, #strong[YDisplayLabels];, #strong[ColorLimits];, #strong[Colormap];, #strong[ColorbarVisible];, #strong[GridVisible];, #strong[CellLabelFormat];, #strong[CellLabelColor];, #strong[MissingDataLabel];, #strong[FontColor];, #strong[FontSize]; et #strong[Visible];.


== Exemples

Afficher une carte de chaleur numérique.

``````matlab
C = [1 2 3; 4 5 6];
heatmap(C);
``````


#align(center)[#image("heatmap_1.svg")]
Utiliser des étiquettes de lignes et colonnes.

``````matlab
C = [3 7 2; 6 5 8];
heatmap({'A', 'B', 'C'}, {'Low', 'High'}, C, ...
  'Title', 'Scores', 'XLabel', 'Column', 'YLabel', 'Group');
``````


#align(center)[#image("heatmap_2.svg")]
Créer une carte de chaleur depuis des catégories de table.

``````matlab
T = table({'B'; 'A'; 'B'}, {'Y'; 'X'; 'X'}, [2; 5; 8], ...
  'VariableNames', {'x', 'y', 'v'});
heatmap(T, 'x', 'y', 'ColorVariable', 'v');
``````


#align(center)[#image("heatmap_3.svg")]
Personnaliser les couleurs et les étiquettes.

``````matlab
C = peaks(12);
heatmap(C, 'ColorLimits', [-6 8], 'Colormap', turbo(64), ...
  'CellLabelFormat', '%0.1f', 'GridVisible', 'off');
``````


#align(center)[#image("heatmap_4.svg")]

== Voir aussi

#nlink(<graphics:4_images.imagesc>)[imagesc];, #nlink(<graphics:3_labels_styling.4_labels_annotations.colorbar>)[colorbar];, #nlink(<graphics:3_labels_styling.2_color_styling.colormaps.colormap>)[colormap];.
