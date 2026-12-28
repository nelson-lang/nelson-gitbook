#import "../nelson_help.typ": *

= RateLimiterDynamic <nflow_blocks:nonlinear.RateLimiterDynamic>


#block-icon(image("RateLimiterDynamic.svg"))

Limite les vitesses de montée et de descente d’un signal à des pentes données par deux signaux d’entrée.

== Syntaxe

- #raw("Block type: RateLimiterDynamic");

== Argument d'entrée

/ up: Vitesse de montée maximale en unités par seconde (signal), étendue si scalaire.
/ u: Signal numérique u (scalaire ou vecteur).
/ lo: Vitesse de descente maximale en unités par seconde (signal, en général négatif), étendue si scalaire.

== Argument de sortie

/ y: Signal à vitesse limitée.

== Description

Limite les vitesses de montée et de descente d’un signal à des pentes données par deux signaux d’entrée.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs non linéaires], 
  [Type], [#raw("RateLimiterDynamic");], 
  [Libellé], [Rate Limiter Dynamic], 
)
  #strong[Description];

 Le bloc borne la variation de sa sortie sur un pas de la simulation : elle monte d’au plus up\*dt et descend d’au plus -lo\*dt, dt étant le pas de base. Les ports d’entrée suivent l’ordre up, u, lo du bloc du standard de fait.

 La première sortie est la première entrée : y(0) \= u(0) (pas de rampe depuis 0 au départ).

 Le bloc travaille en temps discret sur le pas de base : une simulation à pas variable utilise le pas effectué.

 #strong[Paramètres];

 Ce bloc n’a pas de paramètre.

 #strong[Algorithmes];

 

- y(k) \= u(k) bornée dans \[y(k-1) + lo\*dt, y(k-1) + up\*dt\] ; la borne haute l’emporte si les deux bornes se croisent.
- La sortie précédente est enregistrée une fois par pas majeur (UPDATE). #strong[Équation ou règle];

 #latex("y(k) = \\min\\left(\\max\\left(u(k),\\ y(k-1) + lo\\,\\Delta t\\right),\\ y(k-1) + up\\,\\Delta t\\right), \\quad y(0) = u(0)"); #strong[Capacités étendues];

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources de l’implémentation];

 

#source-ref("modules/nflow_blocks/libraries/nonlinear/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/nonlinear/RateLimiterDynamic.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:nonlinear.RateLimiter>)[RateLimiter];, #nlink(<nflow_blocks:nonlinear.SaturationDynamic>)[SaturationDynamic];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
