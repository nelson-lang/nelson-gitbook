#import "../nelson_help.typ": *

= RelTemperatureSensor <nflow_blocks:acausal_thermal.RelTemperatureSensor>


#block-icon(image("RelTemperatureSensor.svg"))

Mesure la différence de température T\_a - T\_b.

== Syntaxe

- #raw("Type de bloc : RelTemperatureSensor");

== Argument d'entrée

/ broches physiques: 2 broche(s) physique(s) non orientée(s) ; 0 entrée(s) de signal.

== Argument de sortie

/ ports de signal: 1 sortie(s) de signal (lectures de capteur).

== Description

Composant acausal (Thermique (acausal)). Mesure la différence de température T\_a - T\_b.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Thermique (acausal)], 
  [Type], [#raw("RelTemperatureSensor");], 
  [Libellé], [RelTemperatureSensor], 
  [Solveur], [Abaisse vers #raw("physicalIsland");. Solveur de référence #raw("dae"); (différentiel-algébrique) ; la boucle à pas fixe et les solveurs explicites natifs (#raw("ode1");\/#raw("ode4");\/#raw("ode45");) sont également pris en charge (un îlot multicorps articulé nécessite #raw("dae");).], 
)
  #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/acausal_thermal/library.json", title: "Manifest")

 

#source-code("modules/nflow_blocks/functions/+NFlow/+internal/acausalCatalog.m", title: "Catalog")[
``````matlab
  c{end + 1} = entry('RelTemperatureSensor', 'Thermal', 'thermal', 'physicalIsland', ...
    'voltageSensor', {{'a', 'a'}, {'b', 'b'}}, {}, '', 'voltage', ...
    'Measures the temperature difference T_a - T_b.');
``````
]

== Voir aussi

#nlink(<nflow_blocks:acausal_thermal.HeatCapacitor>)[HeatCapacitor];, #nlink(<nflow_blocks:acausal_thermal.ThermalConductor>)[ThermalConductor];, #nlink(<nflow_blocks:acausal_thermal.ThermalResistor>)[ThermalResistor];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
