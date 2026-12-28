#import "../nelson_help.typ": *

= Polar2Cart <nflow_blocks:math.Polar2Cart>


#block-icon(image("Polar2Cart.svg"))

Convertit des coordonnées polaires en coordonnées cartésiennes.

== Syntaxe

- #raw("Block type: Polar2Cart");

== Argument d'entrée

/ r: Rayon.
/ theta: Angle en radians.

== Argument de sortie

/ x: x \= r cos(theta).
/ y: y \= r sin(theta).

== Description

Convertit des coordonnées polaires en coordonnées cartésiennes.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs mathématiques], 
  [Type], [#raw("Polar2Cart");], 
  [Libellé], [Polar to Cartesian], 
)
  #strong[Description];

 Conversion élément par élément ; une entrée scalaire est étendue à la largeur de l’autre. Ni paramètre ni état.

 #strong[Paramètres];

 Ce bloc n’a pas de paramètre.

 #strong[Algorithmes];

 

- x \= r cos(theta), y \= r sin(theta), élément par élément. #strong[Équation ou règle];

 #latex("x = r\\cos\\theta, \\quad y = r\\sin\\theta"); #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources de l’implémentation];

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/Polar2Cart.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:math.Cart2Polar>)[Cart2Polar];, #nlink(<nflow_blocks:math.Trigonometry>)[Trigonometry];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
