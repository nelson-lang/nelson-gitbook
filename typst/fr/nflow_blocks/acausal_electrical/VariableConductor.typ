#import "../nelson_help.typ": *

= VariableConductor <nflow_blocks:acausal_electrical.VariableConductor>


#block-icon(image("VariableConductor.svg"))

Conducteur dont la conductance G est définie par le signal d entrée.

== Syntaxe

- #raw("Type de bloc : VariableConductor");

== Argument d'entrée

/ broches physiques: 2 broche(s) physique(s) non orientée(s) ; 1 entrée(s) signal.

== Argument de sortie

/ ports signal: 0 sortie(s) signal (lectures de capteur).

== Description

Composant acausal (Électrique (acausal)). Conducteur dont la conductance G est définie par le signal d entrée.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Électrique (acausal)], 
  [Type], [#raw("VariableConductor");], 
  [Libellé], [VariableConductor], 
  [Solveur], [Abaisse vers #raw("physicalIsland");. Solveur de référence #raw("dae"); (différentiel-algébrique) ; la boucle à pas fixe et les solveurs explicites natifs (#raw("ode1");\/#raw("ode4");\/#raw("ode45");) sont également pris en charge (un îlot multicorps articulé nécessite #raw("dae");).], 
)
  #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/acausal_electrical/library.json", title: "Manifest")

 

#source-code("modules/nflow_blocks/functions/+NFlow/+internal/acausalCatalog.m", title: "Catalog")[
``````matlab
  c{end + 1} = entry('VariableConductor', 'Electrical', 'electrical', 'physicalIsland', ...
    'variableConductor', {{'p', 'a'}, {'n', 'b'}}, {}, 'G', '', ...
    'Conductor whose conductance G is set by the input signal.');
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
