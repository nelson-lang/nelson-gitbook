#import "../nelson_help.typ": *

= RotAccelerate <nflow_blocks:acausal_rotational.RotAccelerate>


#block-icon(image("RotAccelerate.svg"))

Mouvement impose : l accélération angulaire de la bride suit le signal d entrée.

== Syntaxe

- #raw("Type de bloc : RotAccelerate");

== Argument d'entrée

/ broches physiques: 1 broche(s) physique(s) non orientée(s) ; 1 entrée(s) de signal.

== Argument de sortie

/ ports de signal: 0 sortie(s) de signal (lectures de capteur).

== Description

Composant acausal (Rotation (acausal)). Mouvement impose : l accélération angulaire de la bride suit le signal d entrée.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Rotation (acausal)], 
  [Type], [#raw("RotAccelerate");], 
  [Libellé], [RotAccelerate], 
  [Solveur], [Abaisse vers #raw("mechanicalTranslationalIsland");. Solveur de référence #raw("dae"); (différentiel-algébrique) ; la boucle à pas fixe et les solveurs explicites natifs (#raw("ode1");\/#raw("ode4");\/#raw("ode45");) sont également pris en charge (un îlot multicorps articulé nécessite #raw("dae");).], 
)
  #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/acausal_rotational/library.json", title: "Manifest")

 

#source-code("modules/nflow_blocks/functions/+NFlow/+internal/acausalCatalog.m", title: "Catalog")[
``````matlab
  c{end + 1} = entry('RotAccelerate', 'Rotational', 'rotational', 'mechanicalTranslationalIsland', ...
    'accelerate', {{'flange', 'node'}}, {{'phi0', 's0', 0, 'rad'}, {'w0', 'v0', 0, 'rad/s'}}, 'a', '', ...
    'Prescribed motion: the flange angular acceleration follows the input signal.');
``````
]

== Voir aussi

#nlink(<nflow_blocks:acausal_rotational.EMF>)[EMF];, #nlink(<nflow_blocks:acausal_rotational.Inertia>)[Inertia];, #nlink(<nflow_blocks:acausal_rotational.RotSpring>)[RotSpring];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
