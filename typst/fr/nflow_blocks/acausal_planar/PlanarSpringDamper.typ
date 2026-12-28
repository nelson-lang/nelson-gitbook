#import "../nelson_help.typ": *

= PlanarSpringDamper <nflow_blocks:acausal_planar.PlanarSpringDamper>


#block-icon(image("PlanarSpringDamper.svg"))

Ressort-amortisseur linéaire 2D entre les points aux reperes a et b : F \= -(c dr + d dv).

== Syntaxe

- #raw("Type de bloc : PlanarSpringDamper");

== Argument d'entrée

/ broches physiques: 2 broche(s) physique(s) non orientée(s) ; 0 entrée(s) de signal.

== Argument de sortie

/ ports de signal: 0 sortie(s) de signal (lectures de capteur).

== Description

Composant acausal (Planaire (acausal)). Ressort-amortisseur linéaire 2D entre les points aux reperes a et b : F \= -(c dr + d dv).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Planaire (acausal)], 
  [Type], [#raw("PlanarSpringDamper");], 
  [Libellé], [PlanarSpringDamper], 
  [Solveur], [Abaisse vers #raw("planarMechanicalIsland");. Solveur de référence #raw("dae"); (algébro-différentiel) ; la boucle à pas fixe et les solveurs explicites natifs (#raw("ode1");\/#raw("ode4");\/#raw("ode45");) sont également pris en charge (un îlot multicorps articulé nécessite #raw("dae");).], 
)
  #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/acausal_planar/library.json", title: "Manifest")

 

#source-code("modules/nflow_blocks/functions/+NFlow/+internal/planarCatalog.m", title: "Catalog")[
``````matlab
  c{end + 1} = pl_entry('PlanarSpringDamper', 'Forces', {'a', 'b'}, ...
    {{'c', 100, 'N/m'}, {'d', 1, 'N.s/m'}}, '', ...
    'Linear 2D spring-damper between the points at frames a and b: F = -(c dr + d dv).');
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
