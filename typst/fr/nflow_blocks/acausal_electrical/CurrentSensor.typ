#import "../nelson_help.typ": *

= CurrentSensor <nflow_blocks:acausal_electrical.CurrentSensor>


#block-icon(image("CurrentSensor.svg"))

Mesure le courant de branche de p vers n (amperemetre idéal).

== Syntaxe

- #raw("Type de bloc : CurrentSensor");

== Argument d'entrée

/ broches physiques: 2 broche(s) physique(s) non orientée(s) ; 0 entrée(s) de signal.

== Argument de sortie

/ ports de signal: 1 sortie(s) de signal (lectures de capteur).

== Description

Composant acausal (Électrique (acausal)). Mesure le courant de branche de p vers n (amperemetre idéal).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Électrique (acausal)], 
  [Type], [#raw("CurrentSensor");], 
  [Libellé], [CurrentSensor], 
  [Solveur], [Abaisse vers #raw("physicalIsland");. Solveur de référence #raw("dae"); (différentiel-algébrique) ; la boucle à pas fixe et les solveurs explicites natifs (#raw("ode1");\/#raw("ode4");\/#raw("ode45");) sont également pris en charge (un îlot multicorps articulé nécessite #raw("dae");).], 
)
  #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/acausal_electrical/library.json", title: "Manifest")

 

#source-code("modules/nflow_blocks/functions/+NFlow/+internal/acausalCatalog.m", title: "Catalog")[
``````matlab
  c{end + 1} = entry('CurrentSensor', 'Electrical', 'electrical', 'physicalIsland', ...
    'currentSensor', {{'p', 'a'}, {'n', 'b'}}, {}, '', 'current', ...
    'Measures the branch current p -> n (ideal ammeter).');
``````
]

== Voir aussi

#nlink(<nflow_blocks:acausal_electrical.Ground>)[Ground];, #nlink(<nflow_blocks:acausal_electrical.Resistor>)[Resistor];, #nlink(<nflow_blocks:acausal_electrical.HeatingResistor>)[HeatingResistor];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
