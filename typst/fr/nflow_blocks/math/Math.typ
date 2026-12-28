#import "../nelson_help.typ": *

= Math <nflow_blocks:math.Math>

Fonction mathématique de l’entrée.

== Syntaxe

- #raw("Block type: Math");

== Argument d'entrée

/ input ports: 1 input port(s) declared.

== Argument de sortie

/ output ports: 1 output port(s) declared.

== Description

Fonction mathématique de l’entrée.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Blocs math], 
  [Type], [#raw("Math");], 
  [Label], [Math Function], 
)
 #strong[Description];

 Applique la fonction mathématique sélectionnée par le paramètre #raw("Function");, élément par élément, avec expansion scalaire pour les signaux vectoriels.

 #strong[Function];

 Valeurs à une entrée : #raw("exp"); (par défaut), #raw("log");, #raw("10^u"); (10 puissance l’entrée), #raw("log10");, #raw("magnitude^2"); (|u|^2), #raw("square"); (u\*u), #raw("conj"); (conjugué complexe), #raw("reciprocal"); (1\/u).

 Valeurs à deux entrées (u1 sur le port 1, u2 sur le port 2) : #raw("pow"); (u1^u2), #raw("hypot"); (sqrt(u1^2+u2^2)), #raw("rem"); (reste du signe de u1), #raw("mod"); (modulo du signe de u2, mod(u1,0)\=u1).

 Seules ces 12 valeurs sont acceptées. Les fonctions trigonométriques et hyperboliques (#raw("sin");, #raw("cos");, #raw("tan");, #raw("asin");, #raw("acos");, #raw("atan");, #raw("sinh");, #raw("cosh");, #raw("tanh");) sont des valeurs du bloc #nlink(<nflow_blocks:math.Trigonometry>)[Trigonometry]; (même #raw("Function");), la racine carrée est le bloc #nlink(<nflow_blocks:math.Sqrt>)[Sqrt]; et le signe est le bloc #nlink(<nflow_blocks:math.Signum>)[Signum];. Un bloc Math avec l’une de ces fonctions, ou avec une autre valeur, est refusé avant une simulation, avant une génération de code et par NFlow.validate, avec une erreur qui nomme le bloc ou la valeur à utiliser.

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 #strong[Sources d’implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/Math.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:math.Trigonometry>)[Trigonometry];, #nlink(<nflow_blocks:math.Sqrt>)[Sqrt];, #nlink(<nflow_blocks:math.Signum>)[Signum];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [remplace l'ancien bloc de conjugué complexe (voir block\_names) : Function "conj" ; valeurs de paramètres du standard de fait (fonctions trigonométriques dans Trigonometry, sqrt dans Sqrt, sign dans Signum)],
)

// Auteur: Allan CORNET
