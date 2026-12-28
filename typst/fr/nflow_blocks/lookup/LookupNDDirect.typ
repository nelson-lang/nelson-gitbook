#import "../nelson_help.typ": *

= LookupNDDirect <nflow_blocks:lookup.LookupNDDirect>

Table de consultation directe (n-D) sans interpolation.

== Syntaxe

- #raw("Block type: LookupNDDirect");

== Argument d'entrée

/ input ports: 2 input port(s) declared.

== Argument de sortie

/ output ports: 1 output port(s) declared.

== Description

Table de consultation directe (n-D) sans interpolation.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Tables de consultation], 
  [Type], [#raw("LookupNDDirect");], 
  [Label], [Direct Lookup Table (n-D)], 
)
 #strong[Description];

 N entrées d indices entiers sélectionnent un élément d une Table statique column-major (mode Élément). Les tailles par dimension viennent de TableDimensions ; chaque indice est arrondi et borne (base zéro).

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/lookup/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/lookup/LookupNDDirect.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:lookup.Lookup_n-D>)[Lookup\_n-D];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
