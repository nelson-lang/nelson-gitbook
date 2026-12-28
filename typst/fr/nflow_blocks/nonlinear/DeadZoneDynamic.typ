#import "../nelson_help.typ": *

= DeadZoneDynamic <nflow_blocks:nonlinear.DeadZoneDynamic>


#block-icon(image("DeadZoneDynamic.svg"))

Sortie nulle dans une zone donnée par deux signaux d’entrée.

== Syntaxe

- #raw("Block type: DeadZoneDynamic");

== Argument d'entrée

/ up: Limite haute (signal), étendue si scalaire.
/ u: Signal numérique u (scalaire ou vecteur).
/ lo: Limite basse (signal), étendue si scalaire.

== Argument de sortie

/ y: Sortie, de la forme de l’entrée la plus large.

== Description

Sortie nulle dans une zone donnée par deux signaux d’entrée.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs non linéaires], 
  [Type], [#raw("DeadZoneDynamic");], 
  [Libellé], [Dead Zone Dynamic], 
)
  #strong[Description];

 La sortie est nulle tant que u reste dans \[lo, up\] ; en dehors, elle vaut l’écart entre u et la borne la plus proche. Les ports d’entrée suivent l’ordre up, u, lo du bloc du standard de fait.

 Le bloc n’a ni paramètre ni état ; sa sortie dépend directement de ses trois entrées.

 #strong[Paramètres];

 Ce bloc n’a pas de paramètre.

 #strong[Algorithmes];

 

- y \= u - up si u \> up, y \= u - lo si u \< lo, y \= 0 sinon, élément par élément. #strong[Équation ou règle];

 #latex("y = \\begin{cases} u - up & u > up \\\\ u - lo & u < lo \\\\ 0 & \\text{otherwise} \\end{cases}"); #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources de l’implémentation];

 

#source-ref("modules/nflow_blocks/libraries/nonlinear/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/nonlinear/DeadZoneDynamic.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:nonlinear.DeadZone>)[DeadZone];, #nlink(<nflow_blocks:nonlinear.SaturationDynamic>)[SaturationDynamic];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
