#import "../nelson_help.typ": *

= Sqrt <nflow_blocks:math.Sqrt>

Famille de racines carrées de l’entrée.

== Syntaxe

- #raw("Block type: Sqrt");

== Argument d'entrée

/ input ports: 1 input port(s) declared.

== Argument de sortie

/ output ports: 1 output port(s) declared.

== Description

Famille de racines carrées de l’entrée.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Blocs math], 
  [Type], [#raw("Sqrt");], 
  [Label], [Sqrt], 
)
 #strong[Description];

 Applique la variante de racine carrée sélectionnée par le paramètre #raw("Function");, élément par élément, avec expansion scalaire pour les signaux vectoriels.

 #strong[Function];

 #raw("sqrt"); : racine carrée #raw("sqrt(u)"); (une entrée négative donne NaN sur le chemin réel).

 #raw("signedSqrt"); : racine carrée signée #raw("sign(u)*sqrt(|u|)"); (toujours réelle).

 #raw("rSqrt"); : racine carrée réciproque #raw("1/sqrt(u)");.

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 #strong[Sources d’implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/Sqrt.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:math.Abs>)[Abs];, #nlink(<nflow_blocks:math.Signum>)[Signum];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
