#import "nelson_help.typ": *

= uiopen <gui:uiopen>

Charge un fichier sélectionne depuis une boîte de dialogue.

== Syntaxe

- #raw("uiopen");
- #raw("uiopen(filter)");
- #raw("uiopen(filter, option)");

== Argument d'entrée

/ filter: File filter passed to the file picker.

== Description

uiopen asks for a file and loads it into the caller workspace using the existing load behavior.

 Un fichier #strong[.m]; s'ouvre dans l'éditeur. Un modèle #strong[.nflow];, ou un fichier dont l'extension a un importeur de modèle enregistré avec #strong[NFlow.registerImporter]; (par exemple une archive #strong[.ssp];), s'ouvre dans l'éditeur nflow par #strong[open\_system];. Les autres formats de fichiers modèles (#strong[.slx];, #strong[.mdl];) sans importeur sont refusés avec une erreur.


== Exemples

Aperçu d une boîte d ouverture de fichier.

``````matlab
f = dialog('Name', 'Open file', 'WindowStyle', 'normal', 'Position', [100 100 420 250]);
uicontrol(f, 'Style', 'edit', 'String', pwd(), 'Position', [28 186 350 24]);
uicontrol(f, 'Style', 'listbox', 'String', {'data.nh5', 'session.mat', 'figure.fig'}, 'Value', 1, 'Position', [28 70 350 105]);
uicontrol(f, 'Style', 'pushbutton', 'String', 'Open', 'Position', [220 28 70 24]);
uicontrol(f, 'Style', 'pushbutton', 'String', 'Cancel', 'Position', [304 28 70 24]);
``````


#align(center)[#image("uiopen_example.svg")]
Open a data file using the default picker.

``````matlab
uiopen()
``````


== Voir aussi

#nlink(<gui:uisave>)[uisave];, #nlink(<gui:uigetfile>)[uigetfile];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version aide API dialogue mise à jour.],
  [2.0.0], [les modèles .nflow et les fichiers des importeurs de modèles enregistrés s'ouvrent par open\_system.],
)

// Auteur: Allan CORNET
