#import "../nelson_help.typ": *

= Resistor <nflow_blocks:acausal_electrical.Resistor>


#block-icon(image("Resistor.svg"))

Résistance linéaire idéale : i \= (v\_p - v\_n) \/ R.

== Syntaxe

- #raw("Type de bloc : Resistor");

== Argument d'entrée

/ broches physiques: 2 broche(s) physique(s) non orientée(s) ; 0 entrée(s) signal.

== Argument de sortie

/ ports signal: 0 sortie(s) signal (lectures de capteur).

== Description

Composant acausal (Électrique (acausal)). Résistance linéaire idéale : i \= (v\_p - v\_n) \/ R.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Électrique (acausal)], 
  [Type], [#raw("Resistor");], 
  [Libellé], [Resistor], 
  [Solveur], [Abaisse vers #raw("physicalIsland");. Solveur de référence #raw("dae"); (différentiel-algébrique) ; la boucle à pas fixe et les solveurs explicites natifs (#raw("ode1");\/#raw("ode4");\/#raw("ode45");) sont également pris en charge (un îlot multicorps articulé nécessite #raw("dae");).], 
)
  #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/acausal_electrical/library.json", title: "Manifest")

 

#source-code("modules/nflow_blocks/functions/+NFlow/+internal/acausalCatalog.m", title: "Catalog")[
``````matlab
  c{end + 1} = entry('Resistor', 'Electrical', 'electrical', 'physicalIsland', ...
    'resistor', {{'p', 'a'}, {'n', 'b'}}, {{'R', 'R', 1000, 'ohm'}}, '', '', ...
    'Ideal linear resistor: i = (v_p - v_n) / R.');
``````
]

== Voir aussi

#nlink(<nflow_blocks:acausal_electrical.Ground>)[Ground];, #nlink(<nflow_blocks:acausal_electrical.HeatingResistor>)[HeatingResistor];, #nlink(<nflow_blocks:acausal_electrical.Conductor>)[Conductor];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
