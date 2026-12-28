#import "../nelson_help.typ": *

= VCV <nflow_blocks:acausal_electrical.VCV>


#block-icon(image("VCV.svg"))

Source de tension commandée en tension : v\_pn \= gain (v\_cp - v\_cn).

== Syntaxe

- #raw("Type de bloc : VCV");

== Argument d'entrée

/ broches physiques: 4 broche(s) physique(s) non orientée(s) ; 0 entrée(s) signal.

== Argument de sortie

/ ports signal: 0 sortie(s) signal (lectures de capteur).

== Description

Composant acausal (Électrique (acausal)). Source de tension commandée en tension : v\_pn \= gain (v\_cp - v\_cn).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Électrique (acausal)], 
  [Type], [#raw("VCV");], 
  [Libellé], [VCV], 
  [Solveur], [Abaisse vers #raw("physicalIsland");. Solveur de référence #raw("dae"); (différentiel-algébrique) ; la boucle à pas fixe et les solveurs explicites natifs (#raw("ode1");\/#raw("ode4");\/#raw("ode45");) sont également pris en charge (un îlot multicorps articulé nécessite #raw("dae");).], 
)
  #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/acausal_electrical/library.json", title: "Manifest")

 

#source-code("modules/nflow_blocks/functions/+NFlow/+internal/acausalCatalog.m", title: "Catalog")[
``````matlab
  c{end + 1} = entry('VCV', 'Electrical', 'electrical', 'physicalIsland', ...
    'vcvs', {{'p', 'a'}, {'n', 'b'}, {'cp', 'c'}, {'cn', 'd'}}, ...
    {{'gain', 'gain', 1, '1'}}, '', '', ...
    'Voltage-controlled voltage source: v_pn = gain (v_cp - v_cn).');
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
