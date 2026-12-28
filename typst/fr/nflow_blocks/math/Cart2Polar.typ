#import "../nelson_help.typ": *

= Cart2Polar <nflow_blocks:math.Cart2Polar>


#block-icon(image("Cart2Polar.svg"))

Convertit des coordonnées cartésiennes en coordonnées polaires.

== Syntaxe

- #raw("Block type: Cart2Polar");

== Argument d'entrée

/ x: Coordonnée x.
/ y: Coordonnée y.

== Argument de sortie

/ r: Rayon sqrt(x^2 + y^2).
/ theta: Angle atan2(y, x) en radians, dans \[-pi, pi\].

== Description

Convertit des coordonnées cartésiennes en coordonnées polaires.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs mathématiques], 
  [Type], [#raw("Cart2Polar");], 
  [Libellé], [Cartesian to Polar], 
)
  #strong[Description];

 Conversion élément par élément ; une entrée scalaire est étendue à la largeur de l’autre. Ni paramètre ni état.

 #strong[Paramètres];

 Ce bloc n’a pas de paramètre.

 #strong[Algorithmes];

 

- r \= sqrt(x^2 + y^2), theta \= atan2(y, x), élément par élément. #strong[Équation ou règle];

 #latex("r = \\sqrt{x^2 + y^2}, \\quad \\theta = \\operatorname{atan2}(y, x)"); #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources de l’implémentation];

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/Cart2Polar.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:math.Polar2Cart>)[Polar2Cart];, #nlink(<nflow_blocks:math.Trigonometry>)[Trigonometry];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
