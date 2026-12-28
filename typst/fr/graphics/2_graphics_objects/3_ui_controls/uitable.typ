#import "../../nelson_help.typ": *

= uitable <graphics:2_graphics_objects.3_ui_controls.uitable>

Crée un composant table (style App Désigner).

== Syntaxe

- #raw("h = uitable()");
- #raw("h = uitable(parent)");
- #raw("h = uitable(..., propertyName, propertyValue)");

== Argument d'entrée

/ parent: parent object.
/ propertyName, propertyValue: name-value pairs.

== Argument de sortie

/ h: UI object.

== Description

#strong[t \= uitable]; crée une table. #strong[Data]; accepte des tableaux numériques, logiques ou cell. Propriétés : #strong[ColumnName]; ('numbered' ou cell), #strong[RowName];, #strong[ColumnWidth];, #strong[ColumnEditable];, #strong[ColumnSortable];, #strong[ColumnFormat];, #strong[RowStriping];, #strong[Sélection];\/#strong[SelectionType];\/#strong[Multiselect];, #strong[DisplayData]; (lecture seule). Callbacks : #strong[CellEditCallback]; (event : Indices, EditData, NewData), #strong[SelectionChangedFcn];.

 Propriétés d'affichage :

 

- #strong[FontName];, #strong[FontSize]; (en #strong[FontUnits];, des points par défaut), #strong[FontWeight];, #strong[FontAngle]; et #strong[ForegroundColor]; s'appliquent aux cellules. L'en-tête des colonnes et l'en-tête des lignes gardent une police fixe de 12 pixels. La hauteur d'une ligne suit la police des cellules.
- #strong[RowName]; : 'numbered' (par défaut) affiche les numéros de ligne, un cell ou un tableau de string affiche ces noms. Une valeur vide (#strong[{}];, #strong['']; ou #strong[\[\]];) masque l'en-tête des lignes. Les noms sont stockés dans un cell colonne et #strong[\[\]]; est stocké comme #strong[''];. #strong[ColumnName]; suit les mêmes règles pour l'en-tête des colonnes.
- #strong[BackgroundColor]; : un tableau n x 3 de triplets RGB, ou des noms de couleur. Quand #strong[RowStriping]; vaut 'on', la ligne k utilise la couleur mod(k - 1, n) + 1. Quand il vaut 'off', toutes les lignes utilisent la première couleur.
- #strong[ColumnWidth]; : 'auto' (par défaut), 'fit', une largeur avec 'x' comme '2x', ou une largeur en pixels, pour toutes les colonnes ou par colonne dans un cell. Les colonnes 'fit' ont la largeur de leur texte le plus long. Les colonnes 'auto' et 'x' se partagent la largeur restante, 'auto' comptant comme '1x'. Les colonnes absentes du cell sont 'auto'.
- Les nombres sont alignés à droite de leur cellule, les textes à gauche.
- #strong[StyleConfigurations]; (lecture seule) : les styles ajoutés par #strong[addStyle];, une ligne par style avec les variables #strong[Target];, #strong[TargetIndex]; et #strong[Style];. Un style colore ou met en forme des cellules, des lignes, des colonnes ou toute la table, dans une figure comme dans une uifigure.
== Exemples

Capture du composant UI pour l'image d'aide.

``````matlab
f = uifigure('Visible', 'off', 'Name', 'Table', 'Position', [100 100 420 260]);
t = uitable(f, 'Data', magic(4), 'ColumnName', {'A', 'B', 'C', 'D'}, 'Position', [55 40 310 180]);
drawnow();
``````


#align(center)[#image("uitable_example.svg")]
uitable

``````matlab

f = uifigure();
t = uitable(f, 'Data', magic(4), 'ColumnName', {'A', 'B', 'C', 'D'}, 'ColumnEditable', true(1, 4));

``````

Lignes nommées, police des cellules plus grande, lignes alternées et colonnes ajustées à leur texte. RowName \= {} masquerait l'en-tête des lignes.

``````matlab

f = figure('Position', [100 100 520 220]);
data = {'Peak pressure', 32.5, 'cmH2O'; 'Tidal volume', 480, 'mL'; 'Rate', 18, '/min'};
t = uitable(f, 'Data', data, 'Position', [10 10 500 200], ...
  'ColumnName', {'Parameter', 'Value', 'Unit'}, 'RowName', {'P1', 'P2', 'P3'}, ...
  'FontSize', 12, 'BackgroundColor', [1 1 1; 0.93 0.96 1], 'ColumnWidth', {'fit', 'auto', 'auto'});

``````


== Voir aussi

#nlink(<gui:uifigure>)[uifigure];, #nlink(<graphics:2_graphics_objects.3_ui_controls.addStyle>)[addStyle];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uistyle>)[uistyle];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET
