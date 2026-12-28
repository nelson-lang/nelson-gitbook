#import "../nelson_help.typ": *

= IdealSwitch <nflow_blocks:acausal_electrical.IdealSwitch>


#block-icon(image("IdealSwitch.svg"))

Interrupteur idéal : commande \> 0.5 -\> court-circuit fermé, sinon ouvert (i \= 0).

== Syntaxe

- #raw("Type de bloc : IdealSwitch");

== Argument d'entrée

/ broches physiques: 2 broche(s) physique(s) non orientée(s) ; 1 entrée(s) de signal.

== Argument de sortie

/ ports de signal: 0 sortie(s) de signal (lectures de capteur).

== Description

Composant acausal (Électrique (acausal)). Interrupteur idéal : commande \> 0.5 -\> court-circuit fermé, sinon ouvert (i \= 0).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Électrique (acausal)], 
  [Type], [#raw("IdealSwitch");], 
  [Libellé], [IdealSwitch], 
  [Solveur], [Abaisse vers #raw("physicalIsland");. Solveur de référence #raw("dae"); (différentiel-algébrique) ; la boucle à pas fixe et les solveurs explicites natifs (#raw("ode1");\/#raw("ode4");\/#raw("ode45");) sont également pris en charge (un îlot multicorps articulé nécessite #raw("dae");).], 
)
  #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/acausal_electrical/library.json", title: "Manifest")

 

#source-code("modules/nflow_blocks/functions/+NFlow/+internal/acausalCatalog.m", title: "Catalog")[
``````matlab
  c{end + 1} = entry('IdealSwitch', 'Electrical', 'electrical', 'physicalIsland', ...
    'switch', {{'p', 'a'}, {'n', 'b'}}, {}, 'control', '', ...
    'Ideal switch: control > 0.5 -> closed short, else open (i = 0).');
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
