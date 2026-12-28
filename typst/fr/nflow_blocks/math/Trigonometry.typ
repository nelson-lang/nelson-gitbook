#import "../nelson_help.typ": *

= Trigonometry <nflow_blocks:math.Trigonometry>

Fonction trigonométrique de l’entrée.

== Syntaxe

- #raw("Block type: Trigonometry");

== Argument d'entrée

/ input ports: 1 input port(s) declared.

== Argument de sortie

/ output ports: 1 output port(s) declared.

== Description

Fonction trigonométrique de l’entrée.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Blocs math], 
  [Type], [#raw("Trigonometry");], 
  [Label], [Trigonometric Function], 
)
 #strong[Description];

 Applique la fonction trigonométrique sélectionnée par le paramètre #raw("Function");, élément par élément, avec expansion scalaire pour les signaux vectoriels. Les angles sont exprimés en radians.

 #strong[Function];

 Valeurs à une entrée : #raw("sin");, #raw("cos");, #raw("tan");, #raw("asin");, #raw("acos");, #raw("atan");, #raw("sinh");, #raw("cosh");, #raw("tanh");, #raw("asinh");, #raw("acosh");, #raw("atanh");.

 #raw("atan2"); utilise deux entrées : #raw("atan2(u1, u2)"); avec u1 sur le port 1 et u2 sur le port 2. #raw("sincos"); produit deux sorties : sin(u) sur le port 1 et cos(u) sur le port 2.

 Toute autre valeur est une erreur qui nomme le bloc, en simulation comme dans le code généré.

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 #strong[Sources d’implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/Trigonometry.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:math.Sqrt>)[Sqrt];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [remplace l'ancien bloc d'arc tangente à deux arguments (voir block\_names) : Function "atan2"],
)

// Auteur: Allan CORNET
