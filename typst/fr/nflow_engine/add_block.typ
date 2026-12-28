#import "nelson_help.typ": *

= add\_block <nflow_engine:add_block>

Ajoute un bloc à un modèle nflow depuis une source de bibliothèque.

== Syntaxe

- #raw("h = add_block(source, destination)");
- #raw("h = add_block(source, destination, name, value, ...)");
- #raw("h = add_block(source, destination, 'MakeNameUnique', 'on')");

== Argument d'entrée

/ args: see the syntaxes above.

== Argument de sortie

/ varargout: see the syntaxes above.

== Description

#strong[add\_block]; ajoute un bloc à un modèle nflow depuis une source de bibliothèque.


== Exemple

``````matlab
new_system('demo');
add_block('nflow/source/Sin', 'demo/Sine');
add_block('nflow/math/Gain', 'demo/Gain', 'Gain', 2);
add_line('demo', 'Sine/1', 'Gain/1');
bdclose('demo');
``````


== Voir aussi

#nlink(<nflow_engine:nflow_build_model>)[nflow\_build\_model];, #nlink(<nflow_engine:nflow_model_format>)[nflow\_model\_format];, #nlink(<nflow_engine:new_system>)[new\_system];, #nlink(<nflow_engine:add_line>)[add\_line];, #nlink(<nflow_engine:set_param>)[set\_param];, #nlink(<nflow_engine:get_param>)[get\_param];, #nlink(<nflow_engine:save_system>)[save\_system];, #nlink(<nflow_engine:close_system>)[close\_system];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
