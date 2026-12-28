#import "../nelson_help.typ": *

= CCV <nflow_blocks:acausal_electrical.CCV>


#block-icon(image("CCV.svg"))

Source de tension commandée en courant : v\_pn \= gain i\_cp (la branche de mesure cp-cn est un court-circuit).

== Syntaxe

- #raw("Type de bloc : CCV");

== Argument d'entrée

/ broches physiques: 4 broche(s) physique(s) non orientée(s) ; 0 entrée(s) de signal.

== Argument de sortie

/ ports de signal: 0 sortie(s) de signal (lectures de capteur).

== Description

Composant acausal (Électrique (acausal)). Source de tension commandée en courant : v\_pn \= gain i\_cp (la branche de mesure cp-cn est un court-circuit).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Électrique (acausal)], 
  [Type], [#raw("CCV");], 
  [Libellé], [CCV], 
  [Solveur], [Abaisse vers #raw("physicalIsland");. Solveur de référence #raw("dae"); (différentiel-algébrique) ; la boucle à pas fixe et les solveurs explicites natifs (#raw("ode1");\/#raw("ode4");\/#raw("ode45");) sont également pris en charge (un îlot multicorps articulé nécessite #raw("dae");).], 
)
  #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/acausal_electrical/library.json", title: "Manifest")

 

#source-code("modules/nflow_blocks/functions/+NFlow/+internal/acausalCatalog.m", title: "Catalog")[
``````matlab
  c{end + 1} = entry('CCV', 'Electrical', 'electrical', 'physicalIsland', ...
    'ccvs', {{'p', 'a'}, {'n', 'b'}, {'cp', 'c'}, {'cn', 'd'}}, ...
    {{'gain', 'gain', 1, 'ohm'}}, '', '', ...
    'Current-controlled voltage source: v_pn = gain i_cp (the sense branch cp-cn is a short).');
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
