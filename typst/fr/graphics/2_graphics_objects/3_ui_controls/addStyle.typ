#import "../../nelson_help.typ": *

= addStyle <graphics:2_graphics_objects.3_ui_controls.addStyle>

Applique un style à des cellules, des lignes ou des colonnes d'une table.

== Syntaxe

- #raw("addStyle(t, s)");
- #raw("addStyle(t, s, 'cell', indices)");
- #raw("addStyle(t, s, 'row', rows)");
- #raw("addStyle(t, s, 'column', columns)");
- #raw("addStyle(t, s, 'table', '')");

== Argument d'entrée

/ t: une uitable, dans une figure ou dans une uifigure.
/ s: un objet uistyle scalaire.
/ indices: une matrice N x 2 d'entiers positifs : une paire \[ligne, colonne\] par cellule.
/ rows: un entier positif ou un vecteur d'entiers positifs.
/ columns: un entier positif, un vecteur d'entiers positifs, ou des noms de variables (un texte, un tableau de string ou un cell de textes) quand #strong[Data]; est une table.

== Description

#strong[addStyle(t, s)]; applique le style #strong[s]; à toute la table, comme #strong[addStyle(t, s, 'table', '')];.

 #strong[addStyle(t, s, target, index)]; l'applique aux cellules, lignes ou colonnes données par #strong[index];. Le nom de la cible est insensible à la casse.

 Chaque appel ajoute une ligne à la propriété en lecture seule #strong[StyleConfigurations]; de la table. Les styles s'appliquent dans l'ordre d'ajout : quand deux styles fixent la même propriété d'une cellule, le dernier ajouté l'emporte, quelle que soit sa cible. Une propriété vide dans un style garde la valeur donnée par les styles précédents, ou par la table (#strong[BackgroundColor];, #strong[ForegroundColor];, propriétés de police).

 Les indices ne sont pas comparés à la taille de #strong[Data]; : un style sur une ligne ou une colonne qui n'existe pas est conservé et ne dessine rien. Changer #strong[Data]; conserve les styles.

 #strong[removeStyle]; retire des styles.


== Exemple

Styles sur une cellule, une ligne et une colonne.

``````matlab
f = figure('Position', [100 100 420 180]);
t = uitable(f, 'Data', magic(4), 'Position', [10 10 400 160]);
addStyle(t, uistyle('BackgroundColor', [1 0.65 0]), 'cell', [2 3; 4 1]);
addStyle(t, uistyle('FontColor', 'b', 'FontWeight', 'bold'), 'row', 1);
addStyle(t, uistyle('HorizontalAlignment', 'center', 'FontAngle', 'italic'), 'column', 4);
t.StyleConfigurations
``````


== Voir aussi

#nlink(<graphics:2_graphics_objects.3_ui_controls.uistyle>)[uistyle];, #nlink(<graphics:2_graphics_objects.3_ui_controls.removeStyle>)[removeStyle];, #nlink(<graphics:2_graphics_objects.3_ui_controls.uitable>)[uitable];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
