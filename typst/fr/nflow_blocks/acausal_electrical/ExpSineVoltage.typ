#import "../nelson_help.typ": *

= ExpSineVoltage <nflow_blocks:acausal_electrical.ExpSineVoltage>


#block-icon(image("ExpSineVoltage.svg"))

Source de tension sinusoidale amortie exponentiellement.

== Syntaxe

- #raw("Type de bloc : ExpSineVoltage");

== Argument d'entrée

/ broches physiques: 2 broche(s) physique(s) non orientée(s) ; 0 entrée(s) de signal.

== Argument de sortie

/ ports de signal: 0 sortie(s) de signal (lectures de capteur).

== Description

Composant acausal (Électrique (acausal)). Source de tension sinusoidale amortie exponentiellement.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Électrique (acausal)], 
  [Type], [#raw("ExpSineVoltage");], 
  [Libellé], [ExpSineVoltage], 
  [Solveur], [Abaisse vers #raw("physicalIsland");. Solveur de référence #raw("dae"); (différentiel-algébrique) ; la boucle à pas fixe et les solveurs explicites natifs (#raw("ode1");\/#raw("ode4");\/#raw("ode45");) sont également pris en charge (un îlot multicorps articulé nécessite #raw("dae");).], 
)
  #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/acausal_electrical/library.json", title: "Manifest")

 

#source-code("modules/nflow_blocks/functions/+NFlow/+internal/acausalCatalog.m", title: "Catalog")[
``````matlab
  c{end + 1} = entry('ExpSineVoltage', 'Electrical', 'electrical', 'physicalIsland', ...
    'vsource', {{'p', 'a'}, {'n', 'b'}}, ...
    {{'Amplitude', 'Amplitude', 1, 'V'}, {'Frequency', 'Frequency', 2, 'Hz'}, ...
     {'Damping', 'Damping', 0.5, '1/s'}, {'Phase', 'Phase', 0, 'rad'}}, ...
    '', '', 'Exponentially damped sine voltage source.');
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
