# uitable

Crée un composant table (style App Désigner).

## 📝 Syntaxe

- h = uitable()
- h = uitable(parent)
- h = uitable(..., propertyName, propertyValue)

## 📥 Argument d'entrée

- parent - parent object.
- propertyName, propertyValue - name-value pairs.

## 📤 Argument de sortie

- h - UI object.

## 📄 Description


<b>t = uitable</b> crée une table. <b>Data</b> accepte des tableaux numériques, logiques ou cell. Propriétés : <b>ColumnName</b> ('numbered' ou cell), <b>RowName</b>, <b>ColumnWidth</b>, <b>ColumnEditable</b>, <b>ColumnSortable</b>, <b>ColumnFormat</b>, <b>RowStriping</b>, <b>Sélection</b>/<b>SelectionType</b>/<b>Multiselect</b>, <b>DisplayData</b> (lecture seule). Callbacks : <b>CellEditCallback</b> (event : Indices, EditData, NewData), <b>SelectionChangedFcn</b>. 

Propriétés d'affichage : 

- <b>FontName</b>, <b>FontSize</b> (en <b>FontUnits</b>, des points par défaut), <b>FontWeight</b>, <b>FontAngle</b> et <b>ForegroundColor</b> s'appliquent aux cellules. L'en-tête des colonnes et l'en-tête des lignes gardent une police fixe de 12 pixels. La hauteur d'une ligne suit la police des cellules. 
- <b>RowName</b> : 'numbered' (par défaut) affiche les numéros de ligne, un cell ou un tableau de string affiche ces noms. Une valeur vide (<b>{}</b>, <b>''</b> ou <b>[]</b>) masque l'en-tête des lignes. Les noms sont stockés dans un cell colonne et <b>[]</b> est stocké comme <b>''</b>. <b>ColumnName</b> suit les mêmes règles pour l'en-tête des colonnes. 
- <b>BackgroundColor</b> : un tableau n x 3 de triplets RGB, ou des noms de couleur. Quand <b>RowStriping</b> vaut 'on', la ligne k utilise la couleur mod(k - 1, n) + 1. Quand il vaut 'off', toutes les lignes utilisent la première couleur. 
- <b>ColumnWidth</b> : 'auto' (par défaut), 'fit', une largeur avec 'x' comme '2x', ou une largeur en pixels, pour toutes les colonnes ou par colonne dans un cell. Les colonnes 'fit' ont la largeur de leur texte le plus long. Les colonnes 'auto' et 'x' se partagent la largeur restante, 'auto' comptant comme '1x'. Les colonnes absentes du cell sont 'auto'. 
- Les nombres sont alignés à droite de leur cellule, les textes à gauche. 
- <b>StyleConfigurations</b> (lecture seule) : les styles ajoutés par <b>addStyle</b>, une ligne par style avec les variables <b>Target</b>, <b>TargetIndex</b> et <b>Style</b>. Un style colore ou met en forme des cellules, des lignes, des colonnes ou toute la table, dans une figure comme dans une uifigure.

## 💡 Exemples

Capture du composant UI pour l'image d'aide.

```matlab
f = uifigure('Visible', 'off', 'Name', 'Table', 'Position', [100 100 420 260]);
t = uitable(f, 'Data', magic(4), 'ColumnName', {'A', 'B', 'C', 'D'}, 'Position', [55 40 310 180]);
drawnow();
```
<img src="uitable_example.svg" align="middle"/>
uitable

```matlab

f = uifigure();
t = uitable(f, 'Data', magic(4), 'ColumnName', {'A', 'B', 'C', 'D'}, 'ColumnEditable', true(1, 4));

```
Lignes nommées, police des cellules plus grande, lignes alternées et colonnes ajustées à leur texte. RowName = {} masquerait l'en-tête des lignes.

```matlab

f = figure('Position', [100 100 520 220]);
data = {'Peak pressure', 32.5, 'cmH2O'; 'Tidal volume', 480, 'mL'; 'Rate', 18, '/min'};
t = uitable(f, 'Data', data, 'Position', [10 10 500 200], ...
  'ColumnName', {'Parameter', 'Value', 'Unit'}, 'RowName', {'P1', 'P2', 'P3'}, ...
  'FontSize', 12, 'BackgroundColor', [1 1 1; 0.93 0.96 1], 'ColumnWidth', {'fit', 'auto', 'auto'});

```


## 🔗 Voir aussi

[uifigure](../../../gui/uifigure.md), [addStyle](../../../graphics/2_graphics_objects/3_ui_controls/addStyle.md), [uistyle](../../../graphics/2_graphics_objects/3_ui_controls/uistyle.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
