#import "nelson_help.typ": *

= openvar <gui:openvar>

Ouvre une variable dans l'éditeur de variables

== Syntaxe

- #raw("openvar(varname)");

== Argument d'entrée

/ varname: a string or row vector characters: Name of the variable to open. Must exist in the current workspace.

== Description

#strong[openvar(varname)]; ouvre la variable nommée #strong[varname]; dans l'éditeur de variables de Nelson pour inspection et édition graphique.

 Toutes les modifications effectuées dans l'éditeur sont appliquées immédiatement dans le workspace.

 L'éditeur de variables supporte les scalaires, vecteurs, matrices, chaînes, cellules, tables et structures. Les tableaux multidimensionnels peuvent être visualisés mais leur édition peut être limitée.

 Vous pouvez également ouvrir une variable en double-cliquant dessus dans le panneau Variables.

 L'éditeur se synchronise automatiquement avec le workspace courant.

 Contenu éditable : dans les structures (struct), cellules (cell) et tables (table), seuls les éléments scalaires sont éditables.

 Nelson offre une intégration complète du presse-papiers avec des tableurs tels que #strong[Microsoft Excel];, #strong[LibreOffice Calc]; et #strong[OpenOffice Calc];.

 Vous pouvez copier des variables depuis l'éditeur de variables et les coller directement dans ces applications, et inversement.

 
#align(center)[#image("openvar.png")]



== Exemple

``````matlab
A = [1 2 3; 4 5 6]; openvar("A");
``````


== Voir aussi

#nlink(<gui:workspace>)[workspace];, #nlink(<gui:filebrowser>)[filebrowser];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.15.0], [version initiale],
)

// Auteur: Allan CORNET
