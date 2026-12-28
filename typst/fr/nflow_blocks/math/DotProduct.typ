#import "../nelson_help.typ": *

= DotProduct <nflow_blocks:math.DotProduct>

Produit scalaire de deux vecteurs d entrée.

== Syntaxe

- #raw("Block type: DotProduct");

== Argument d'entrée

/ input ports: 2 input port(s) declared.

== Argument de sortie

/ output ports: 1 output port(s) declared.

== Description

Produit scalaire de deux vecteurs d entrée.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Blocs math], 
  [Type], [#raw("DotProduct");], 
  [Label], [Dot Product], 
)
 #strong[Description];

 Calcule la somme sur i de a\[i\]\*b\[i\] pour les deux vecteurs d entrée et produit le résultat scalaire.

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/matrix/vectorMath.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:math.Sum>)[Sum];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
