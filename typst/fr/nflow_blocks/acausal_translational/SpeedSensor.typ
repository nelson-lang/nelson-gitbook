#import "../nelson_help.typ": *

= SpeedSensor <nflow_blocks:acausal_translational.SpeedSensor>


#block-icon(image("SpeedSensor.svg"))

Mesure la vitesse absolue d une bride.

== Syntaxe

- #raw("Type de bloc : SpeedSensor");

== Argument d'entrée

/ broches physiques: 1 broche(s) physique(s) non dirigée(s) ; 0 entrée(s) de signal.

== Argument de sortie

/ ports de signal: 1 sortie(s) de signal (lectures de capteur).

== Description

Composant acausal (Translation (acausal)). Mesure la vitesse absolue d une bride.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Translation (acausal)], 
  [Type], [#raw("SpeedSensor");], 
  [Libellé], [SpeedSensor], 
  [Solveur], [Abaisse vers #raw("mechanicalTranslationalIsland");. Solveur de référence #raw("dae"); (différentiel-algébrique) ; la boucle à pas fixe et les solveurs explicites natifs (#raw("ode1");\/#raw("ode4");\/#raw("ode45");) sont également pris en charge (un îlot multicorps articulé nécessite #raw("dae");).], 
)
  #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/acausal_translational/library.json", title: "Manifest")

 

#source-code("modules/nflow_blocks/functions/+NFlow/+internal/acausalCatalog.m", title: "Catalog")[
``````matlab
  c{end + 1} = entry('SpeedSensor', 'Translational', 'translational', 'mechanicalTranslationalIsland', ...
    'speedSensor', {{'flange', 'node'}}, {}, '', 'speed', ...
    'Measures the absolute velocity of a flange.');
``````
]

== Voir aussi

#nlink(<nflow_blocks:acausal_translational.TranslationalEMF>)[TranslationalEMF];, #nlink(<nflow_blocks:acausal_translational.Mass>)[Mass];, #nlink(<nflow_blocks:acausal_translational.SlidingMass>)[SlidingMass];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
