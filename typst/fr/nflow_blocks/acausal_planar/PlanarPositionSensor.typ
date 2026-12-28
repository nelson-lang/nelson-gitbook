#import "../nelson_help.typ": *

= PlanarPositionSensor <nflow_blocks:acausal_planar.PlanarPositionSensor>


#block-icon(image("PlanarPositionSensor.svg"))

Position absolue du point du repère a selon l axe choisi (x, y) ou l angle du corps (phi).

== Syntaxe

- #raw("Type de bloc : PlanarPositionSensor");

== Argument d'entrée

/ broches physiques: 1 broche(s) physique(s) non orientée(s) ; 0 entrée(s) de signal.

== Argument de sortie

/ ports de signal: 1 sortie(s) de signal (lectures de capteur).

== Description

Composant acausal (Planaire (acausal)). Position absolue du point du repère a selon l axe choisi (x, y) ou l angle du corps (phi).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Planaire (acausal)], 
  [Type], [#raw("PlanarPositionSensor");], 
  [Libellé], [PlanarPositionSensor], 
  [Solveur], [Abaisse vers #raw("planarMechanicalIsland");. Solveur de référence #raw("dae"); (algébro-différentiel) ; la boucle à pas fixe et les solveurs explicites natifs (#raw("ode1");\/#raw("ode4");\/#raw("ode45");) sont également pris en charge (un îlot multicorps articulé nécessite #raw("dae");).], 
)
  #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/acausal_planar/library.json", title: "Manifest")

 

#source-code("modules/nflow_blocks/functions/+NFlow/+internal/planarCatalog.m", title: "Catalog")[
``````matlab
  c{end + 1} = pl_entry('PlanarPositionSensor', 'Sensors', {'a'}, ...
    {{'axis', 'x', 'x|y|phi'}}, 'output', ...
    'Absolute position of the frame-a point along the chosen axis (x, y) or the body angle (phi).');
``````
]

== Voir aussi

#nlink(<nflow_blocks:acausal_planar.PlanarWorld>)[PlanarWorld];, #nlink(<nflow_blocks:acausal_planar.PlanarFixed>)[PlanarFixed];, #nlink(<nflow_blocks:acausal_planar.PlanarBody>)[PlanarBody];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET
