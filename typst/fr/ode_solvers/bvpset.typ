#import "nelson_help.typ": *

= bvpset <ode_solvers:bvpset>

Crée ou met à jour des options BVP.

== Syntaxe

- #raw("options = bvpset()");
- #raw("options = bvpset(name, value)");

== Description

#strong[bvpset]; crée des options pour les solveurs de problèmes aux limites.

 

#table(
  columns: 2,
  [Option], [Rôle], 
  [#strong[RelTol];, #strong[AbsTol];], [Tolérances de résolution.], 
  [#strong[NMax];], [Nombre maximal de points de maillage.], 
  [#strong[FJacobian];, #strong[BCJacobian];], [Jacobiens analytiques pour l équation et les conditions aux limites.], 
  [#strong[Vectorized];, #strong[SingularTerm];, #strong[Stats];], [Vectorisation, terme singulier et affichage des statistiques.], 
)
 Les noms pris en charge incluent #strong[AbsTol];, #strong[RelTol];, #strong[NMax];, #strong[Stats];, #strong[Vectorized];, #strong[FJacobian];, #strong[BCJacobian]; et #strong[SingularTerm];. #strong[FJacobian]; et #strong[BCJacobian]; sont utilisés ensemble par l'itération de Newton quand les deux callbacks sont présents.


== Exemple

Exemple complet des fonctionnalités DDE et BVP ajoutées.

``````matlab
rootPath = modulepath('ode_solvers', 'root');
run([rootPath, '/examples/dde_bvp_added_features_example.m'])
``````


== Voir aussi

#nlink(<ode_solvers:bvpget>)[bvpget];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
