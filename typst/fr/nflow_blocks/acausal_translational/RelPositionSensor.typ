#import "../nelson_help.typ": *

= RelPositionSensor <nflow_blocks:acausal_translational.RelPositionSensor>


#block-icon(image("RelPositionSensor.svg"))

Mesure la position relative s\_a - s\_b entre deux brides.

== Syntaxe

- #raw("Type de bloc : RelPositionSensor");

== Argument d'entrée

/ broches physiques: 2 broche(s) physique(s) non dirigée(s) ; 0 entrée(s) de signal.

== Argument de sortie

/ ports de signal: 1 sortie(s) de signal (lectures de capteur).

== Description

Composant acausal (Translation (acausal)). Mesure la position relative s\_a - s\_b entre deux brides.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Translation (acausal)], 
  [Type], [#raw("RelPositionSensor");], 
  [Libellé], [RelPositionSensor], 
  [Solveur], [Abaisse vers #raw("mechanicalTranslationalIsland");. Solveur de référence #raw("dae"); (différentiel-algébrique) ; la boucle à pas fixe et les solveurs explicites natifs (#raw("ode1");\/#raw("ode4");\/#raw("ode45");) sont également pris en charge (un îlot multicorps articulé nécessite #raw("dae");).], 
)
  #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/acausal_translational/library.json", title: "Manifest")

 

#source-code("modules/nflow_blocks/functions/+NFlow/+internal/acausalCatalog.m", title: "Catalog")[
``````matlab
  c{end + 1} = entry('RelPositionSensor', 'Translational', 'translational', 'mechanicalTranslationalIsland', ...
    'relPositionSensor', {{'a', 'a'}, {'b', 'b'}}, {}, '', 'position', ...
    'Measures the relative position s_a - s_b between two flanges.');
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
