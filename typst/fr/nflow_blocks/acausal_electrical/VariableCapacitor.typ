#import "../nelson_help.typ": *

= VariableCapacitor <nflow_blocks:acausal_electrical.VariableCapacitor>


#block-icon(image("VariableCapacitor.svg"))

Condensateur dont la capacité C est définie par un signal (formulation exacte en charge Q).

== Syntaxe

- #raw("Type de bloc : VariableCapacitor");

== Argument d'entrée

/ broches physiques: 2 broche(s) physique(s) non orientée(s) ; 1 entrée(s) signal.

== Argument de sortie

/ ports signal: 0 sortie(s) signal (lectures de capteur).

== Description

Composant acausal (Électrique (acausal)). Condensateur dont la capacité C est définie par un signal (formulation exacte en charge Q).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Électrique (acausal)], 
  [Type], [#raw("VariableCapacitor");], 
  [Libellé], [VariableCapacitor], 
  [Solveur], [Abaisse vers #raw("physicalIsland");. Solveur de référence #raw("dae"); (différentiel-algébrique) ; la boucle à pas fixe et les solveurs explicites natifs (#raw("ode1");\/#raw("ode4");\/#raw("ode45");) sont également pris en charge (un îlot multicorps articulé nécessite #raw("dae");).], 
)
  #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/acausal_electrical/library.json", title: "Manifest")

 

#source-code("modules/nflow_blocks/functions/+NFlow/+internal/acausalCatalog.m", title: "Catalog")[
``````matlab
  c{end + 1} = entry('VariableCapacitor', 'Electrical', 'electrical', 'physicalIsland', ...
    'variableCapacitor', {{'p', 'a'}, {'n', 'b'}}, {{'q0', 'ic', 0, 'C'}}, 'C', '', ...
    'Capacitor whose capacitance C is set by a signal (exact charge Q formulation).');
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
