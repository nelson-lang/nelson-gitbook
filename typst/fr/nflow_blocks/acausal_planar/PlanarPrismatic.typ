#import "../nelson_help.typ": *

= PlanarPrismatic <nflow_blocks:acausal_planar.PlanarPrismatic>


#block-icon(image("PlanarPrismatic.svg"))

Liaison prismatique : le repère b glisse selon l axe monde (dx, dy) passant par le repère a, rotation relative bloquée.

== Syntaxe

- #raw("Type de bloc : PlanarPrismatic");

== Argument d'entrée

/ broches physiques: 2 broche(s) physique(s) non orientée(s) ; 0 entrée(s) de signal.

== Argument de sortie

/ ports de signal: 0 sortie(s) de signal (lectures de capteur).

== Description

Composant acausal (Planaire (acausal)). Liaison prismatique : le repère b glisse selon l axe monde (dx, dy) passant par le repère a, rotation relative bloquée.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Planaire (acausal)], 
  [Type], [#raw("PlanarPrismatic");], 
  [Libellé], [PlanarPrismatic], 
  [Solveur], [Abaisse vers #raw("planarMechanicalIsland");. Solveur de référence #raw("dae"); (algébro-différentiel) ; la boucle à pas fixe et les solveurs explicites natifs (#raw("ode1");\/#raw("ode4");\/#raw("ode45");) sont également pris en charge (un îlot multicorps articulé nécessite #raw("dae");).], 
)
  #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/acausal_planar/library.json", title: "Manifest")

 

#source-code("modules/nflow_blocks/functions/+NFlow/+internal/planarCatalog.m", title: "Catalog")[
``````matlab
  c{end + 1} = pl_entry('PlanarPrismatic', 'Joints', {'a', 'b'}, ...
    {{'dx', 1, '1'}, {'dy', 0, '1'}}, '', ...
    'Prismatic joint: frame b slides along the world axis (dx, dy) through frame a, relative rotation locked.');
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
