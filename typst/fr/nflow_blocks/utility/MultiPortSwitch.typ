#import "../nelson_help.typ": *

= MultiPortSwitch <nflow_blocks:utility.MultiPortSwitch>

Route une des entrées de données vers la sortie, selon une entrée de contrôle.

== Syntaxe

- #raw("Block type: MultiPortSwitch");

== Argument d'entrée

/ input ports: 1 control + N data input port(s) declared.

== Argument de sortie

/ output ports: 1 output port(s) declared.

== Description

Route une des entrées de données vers la sortie, selon une entrée de contrôle.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Utilitaires], 
  [Type], [#raw("MultiPortSwitch");], 
  [Label], [Multiport Switch], 
)
 #strong[Description];

 Le port d entrée 1 est le contrôle ; les autres ports sont des entrées de données. Le contrôle est arrondi et borne au nombre de ports de données (base un), et l entrée de données sélectionnée est copiée sur la sortie élément par élément.

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/routing/MultiPortSwitch.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:utility.Mux>)[Mux];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
