#import "../nelson_help.typ": *

= SaturationDynamic <nflow_blocks:nonlinear.SaturationDynamic>


#block-icon(image("SaturationDynamic.svg"))

Borne un signal entre des limites données par deux signaux d’entrée.

== Syntaxe

- #raw("Block type: SaturationDynamic");

== Argument d'entrée

/ up: Limite haute (signal), étendue si scalaire.
/ u: Signal numérique u (scalaire ou vecteur).
/ lo: Limite basse (signal), étendue si scalaire.

== Argument de sortie

/ y: Signal borné, de la forme de l’entrée la plus large.

== Description

Borne un signal entre des limites données par deux signaux d’entrée.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs non linéaires], 
  [Type], [#raw("SaturationDynamic");], 
  [Libellé], [Saturation Dynamic], 
)
  #strong[Description];

 La sortie est l’entrée u bornée par les signaux up et lo. Les ports d’entrée suivent l’ordre up, u, lo du bloc du standard de fait.

 Le bloc n’a ni paramètre ni état ; sa sortie dépend directement de ses trois entrées.

 #strong[Paramètres];

 Ce bloc n’a pas de paramètre.

 #strong[Algorithmes];

 

- y \= up si u \> up, y \= lo si u \< lo, y \= u sinon (up est testé en premier si lo \> up), élément par élément. #strong[Équation ou règle];

 #latex("y = \\begin{cases} up & u > up \\\\ lo & u < lo \\\\ u & \\text{otherwise} \\end{cases}"); #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources de l’implémentation];

 

#source-ref("modules/nflow_blocks/libraries/nonlinear/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/nonlinear/SaturationDynamic.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:nonlinear.Saturate>)[Saturate];, #nlink(<nflow_blocks:nonlinear.DeadZoneDynamic>)[DeadZoneDynamic];, #nlink(<nflow_blocks:nonlinear.RateLimiterDynamic>)[RateLimiterDynamic];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
