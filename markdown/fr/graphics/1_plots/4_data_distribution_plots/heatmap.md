# heatmap

Créer une carte de chaleur depuis une matrice numérique ou une table.

## 📝 Syntaxe

- heatmap(C)
- heatmap(xvalues, yvalues, C)
- heatmap(tbl, xvar, yvar)
- heatmap(tbl, xvar, yvar, 'ColorVariable', cvar)
- heatmap(parent, ...)
- heatmap(..., propertyName, propertyValue)
- h = heatmap(...)

## 📥 Argument d'entrée

- C - Matrice numérique utilisée comme données de couleur.
- xvalues - Étiquettes des colonnes : cellule de chaînes, string, caractères ou vecteur numérique.
- yvalues - Étiquettes des lignes : cellule de chaînes, string, caractères ou vecteur numérique.
- tbl - Table source utilisée pour calculer les valeurs de couleur.
- xvar - Variable de table utilisée pour les catégories x.
- yvar - Variable de table utilisée pour les catégories y.
- cvar - Variable de table numérique moyennée pour chaque paire de catégories x/y.
- parent - Parent : figure, uifigure, uipanel, uitab, uibuttongroup, uigridlayout ou tiledlayout. Il peut aussi être donné par la paire nom/valeur <b>Parent</b>.
- propertyName - Nom de propriété pris en charge.
- propertyValue - Valeur de propriété.

## 📤 Argument de sortie

- h - Objet graphique heatmap contenant l'image, la grille, les étiquettes et l'état de la barre de couleurs.

## 📄 Description


<b>heatmap</b> affiche une matrice numérique sous forme d'image avec couleurs mises à l'échelle et étiquettes de lignes et colonnes. Pour une table, les catégories sont triées et les données de couleur sont agrégées par paire de catégories. 

Le diagramme prend la place de l'axes courant de <b>parent</b> (ou du diagramme tracé auparavant), avec sa légende et sa barre de couleurs ; les autres enfants du conteneur sont conservés. Sans axes, un nouvel axes est créé, dans la tuile suivante pour un tiledlayout. La figure courante n'est pas modifiée. Un axes ou un groupe n'est pas un parent valide. 

Le diagramme est un enfant de ce conteneur : c'est lui que renvoient <b>Children</b>, <b>allchild</b>, <b>findobj</b>, <b>gca</b> et la propriété <b>CurrentAxes</b> de la figure, et sa propriété <b>Parent</b> est le conteneur. Affecter <b>Parent</b> déplace le diagramme, affecter <b>Position</b>, <b>InnerPosition</b>, <b>OuterPosition</b> ou <b>Units</b> le place, et <b>delete</b> le supprime avec sa barre de couleurs. L'axes qui dessine le diagramme n'est pas listé ; c'est le champ <b>Axes</b> de <b>UserData</b>. 

Sur un heatmap, <b>title</b>, <b>xlabel</b>, <b>ylabel</b>, <b>grid</b>, <b>colormap</b>, <b>clim</b> et <b>colorbar</b> modifient la propriété correspondante du diagramme. <b>hold</b>, <b>axis</b>, <b>cla</b>, <b>legend</b>, <b>line</b> et <b>text</b> ne sont pas pris en charge, et un heatmap ne peut pas être ajouté à un axes maintenu par hold. Un nouveau tracé ou <b>subplot</b> prend la place du diagramme. 

Avec <b>heatmap(tbl, xvar, yvar)</b>, les données de couleur contiennent les comptages et <b>ColorMethod</b> vaut <b>count</b>. Avec <b>ColorVariable</b>, les données de couleur contiennent les moyennes et <b>ColorMethod</b> vaut <b>mean</b>. 

Cette implémentation retourne un objet graphique <b>heatmap</b>. Le champ <b>UserData</b> de l'objet contient <b>ChartType</b>, <b>Axes</b>, <b>Image</b>, <b>Grid</b>, <b>CellLabels</b>, <b>Colorbar</b>, <b>XData</b>, <b>YData</b>, <b>ColorData</b>, <b>SourceTable</b>, <b>XVariable</b>, <b>YVariable</b>, <b>ColorVariable</b>, <b>ColorMethod</b> et <b>Options</b>. 

Les propriétés name/value prises en charge sont <b>Title</b>, <b>XLabel</b>, <b>YLabel</b>, <b>SourceTable</b>, <b>XVariable</b>, <b>YVariable</b>, <b>ColorVariable</b>, <b>ColorMethod</b>, <b>XData</b>, <b>YData</b>, <b>XDisplayLabels</b>, <b>YDisplayLabels</b>, <b>ColorLimits</b>, <b>Colormap</b>, <b>ColorbarVisible</b>, <b>GridVisible</b>, <b>CellLabelFormat</b>, <b>CellLabelColor</b>, <b>MissingDataLabel</b>, <b>FontColor</b>, <b>FontSize</b> et <b>Visible</b>.

## 💡 Exemples

Afficher une carte de chaleur numérique.

```matlab
C = [1 2 3; 4 5 6];
heatmap(C);
```
<img src="heatmap_1.svg" align="middle"/>
Utiliser des étiquettes de lignes et colonnes.

```matlab
C = [3 7 2; 6 5 8];
heatmap({'A', 'B', 'C'}, {'Low', 'High'}, C, ...
  'Title', 'Scores', 'XLabel', 'Column', 'YLabel', 'Group');
```
<img src="heatmap_2.svg" align="middle"/>
Créer une carte de chaleur depuis des catégories de table.

```matlab
T = table({'B'; 'A'; 'B'}, {'Y'; 'X'; 'X'}, [2; 5; 8], ...
  'VariableNames', {'x', 'y', 'v'});
heatmap(T, 'x', 'y', 'ColorVariable', 'v');
```
<img src="heatmap_3.svg" align="middle"/>
Personnaliser les couleurs et les étiquettes.

```matlab
C = peaks(12);
heatmap(C, 'ColorLimits', [-6 8], 'Colormap', turbo(64), ...
  'CellLabelFormat', '%0.1f', 'GridVisible', 'off');
```
<img src="heatmap_4.svg" align="middle"/>


## 🔗 Voir aussi

[imagesc](../../../graphics/4_images/imagesc.md), [colorbar](../../../graphics/3_labels_styling/4_labels_annotations/colorbar.md), [colormap](../../../graphics/3_labels_styling/2_color_styling/colormaps/colormap.md).