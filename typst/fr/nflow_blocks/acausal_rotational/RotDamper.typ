#import "../nelson_help.typ": *

= RotDamper <nflow_blocks:acausal_rotational.RotDamper>


#block-icon(image("RotDamper.svg"))

Amortisseur en rotation : tau \= d (w\_a - w\_b).

== Syntaxe

- #raw("Type de bloc : RotDamper");

== Argument d'entrée

/ broches physiques: 2 broche(s) physique(s) non orientée(s) ; 0 entrée(s) de signal.

== Argument de sortie

/ ports de signal: 0 sortie(s) de signal (lectures de capteur).

== Description

Composant acausal (Rotation (acausal)). Amortisseur en rotation : tau \= d (w\_a - w\_b).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Rotation (acausal)], 
  [Type], [#raw("RotDamper");], 
  [Libellé], [RotDamper], 
  [Solveur], [Abaisse vers #raw("mechanicalTranslationalIsland");. Solveur de référence #raw("dae"); (différentiel-algébrique) ; la boucle à pas fixe et les solveurs explicites natifs (#raw("ode1");\/#raw("ode4");\/#raw("ode45");) sont également pris en charge (un îlot multicorps articulé nécessite #raw("dae");).], 
)
  #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/acausal_rotational/library.json", title: "Manifest")

 

#source-code("modules/nflow_blocks/functions/+NFlow/+internal/acausalCatalog.m", title: "Catalog")[
``````matlab
  c{end + 1} = entry('RotDamper', 'Rotational', 'rotational', 'mechanicalTranslationalIsland', ...
    'damper', {{'a', 'a'}, {'b', 'b'}}, {{'d', 'd', 1, 'N.m.s/rad'}}, '', '', ...
    'Rotational damper: tau = d (w_a - w_b).');
``````
]

== Voir aussi

#nlink(<nflow_blocks:acausal_rotational.EMF>)[EMF];, #nlink(<nflow_blocks:acausal_rotational.Inertia>)[Inertia];, #nlink(<nflow_blocks:acausal_rotational.RotSpring>)[RotSpring];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
