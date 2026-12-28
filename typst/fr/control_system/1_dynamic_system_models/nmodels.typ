#import "../nelson_help.typ": *

= nmodels <control_system:1_dynamic_system_models.nmodels>

Nombre de modèles.

== Syntaxe

- #raw("n = nmodels(sys)");

== Argument d'entrée

/ sys: un modèle LTI.

== Argument de sortie

/ n: nombre de modèles.

== Description

#strong[nmodels(sys)]; renvoie le nombre de modèles du tableau #strong[sys];, ou 1 pour un modèle seul.


== Exemple

``````matlab
n = nmodels(stack(1, tf(1, [1 1]), tf(2, [1 2])))
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.order>)[order];, #nlink(<control_system:1_dynamic_system_models.islti>)[islti];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
