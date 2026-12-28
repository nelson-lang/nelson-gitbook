#import "../nelson_help.typ": *

= repsys <control_system:1_dynamic_system_models.repsys>

Répète un modèle.

== Syntaxe

- #raw("rsys = repsys(sys, [M, N])");
- #raw("rsys = repsys(sys, N)");
- #raw("rsys = repsys(sys, [M, N, S1, S2, ...])");

== Argument d'entrée

/ sys: un modèle LTI.
/ M, N: nombres de copies selon les sorties et les entrées.
/ S1, S2, ...: nombres de copies selon les dimensions du tableau de modèles.

== Argument de sortie

/ rsys: modèle répété.

== Description

#strong[repsys(sys, \[M, N\])]; crée un modèle avec #strong[M x N]; copies de #strong[sys];. #strong[repsys(sys, N)]; équivaut à #strong[repsys(sys, \[N, N\])];.


== Exemple

``````matlab
size(repsys(tf(1, [1 1]), [2 3]))
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.stack>)[stack];, #nlink(<control_system:2_model_conversion_interconnection.append>)[append];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
