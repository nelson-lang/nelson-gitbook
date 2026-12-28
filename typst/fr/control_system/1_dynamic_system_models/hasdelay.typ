#import "../nelson_help.typ": *

= hasdelay <control_system:1_dynamic_system_models.hasdelay>

Vérifie si un modèle a des retards.

== Syntaxe

- #raw("res = hasdelay(sys)");

== Argument d'entrée

/ sys: un modèle LTI.

== Argument de sortie

/ res: vrai si le modèle a un retard d'entrée, de sortie, de voie ou interne.

== Description

Pour un tableau de modèles, #strong[res]; est vrai si au moins un modèle a un retard.


== Exemple

``````matlab
hasdelay(tf(1, [1 1], 'InputDelay', 2))
hasdelay(tf(1, [1 1]))
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.hasInternalDelay>)[hasInternalDelay];, #nlink(<control_system:1_dynamic_system_models.totaldelay>)[totaldelay];, #nlink(<control_system:2_model_conversion_interconnection.absorbDelay>)[absorbDelay];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
