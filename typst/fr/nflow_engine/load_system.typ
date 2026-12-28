#import "nelson_help.typ": *

= load\_system <nflow_engine:load_system>

Charge un modèle nflow depuis un fichier .nflow sans ouvrir l'éditeur.

== Syntaxe

- #raw("h = load_system(fileOrName)");

== Argument d'entrée

/ args: see the syntaxes above.

== Argument de sortie

/ varargout: see the syntaxes above.

== Description

#strong[load\_system]; charge un modèle nflow depuis un fichier .nflow sans ouvrir l'éditeur.

Un fichier d'un autre format dont l'extension a un importeur enregistré (voir #strong[NFlow.registerImporter];), par exemple une archive #strong[.ssp];, est d'abord converti en modèle #strong[.nflow]; dans un dossier de #strong[tempdir()]; ; ce modèle est chargé.


== Exemple

``````matlab
new_system('demo');
add_block('nflow/source/Sin', 'demo/Sine');
add_block('nflow/math/Gain', 'demo/Gain', 'Gain', 2);
add_line('demo', 'Sine/1', 'Gain/1');
bdclose('demo');
``````


== Voir aussi

#nlink(<nflow_engine:new_system>)[new\_system];, #nlink(<nflow_engine:NFlow.registerImporter>)[NFlow.registerImporter];, #nlink(<nflow_engine:add_block>)[add\_block];, #nlink(<nflow_engine:add_line>)[add\_line];, #nlink(<nflow_engine:set_param>)[set\_param];, #nlink(<nflow_engine:get_param>)[get\_param];, #nlink(<nflow_engine:save_system>)[save\_system];, #nlink(<nflow_engine:close_system>)[close\_system];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [les fichiers d'autres formats passent par le registre d'importeurs (NFlow.registerImporter)],
)

// Auteur: Allan CORNET
