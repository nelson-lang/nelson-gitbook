#import "../nelson_help.typ": *

= isproper <control_system:1_dynamic_system_models.isproper>

Vérifie si un modèle est propre.

== Syntaxe

- #raw("res = isproper(sys)");
- #raw("[res, sysr] = isproper(sys)");

== Argument d'entrée

/ sys: un modèle LTI.

== Argument de sortie

/ res: vrai si le modèle est propre.
/ sysr: même modèle, sans les états algébriques d'un modèle descripteur.

== Description

Un modèle est propre quand aucun numérateur n'a un degré supérieur à celui de son dénominateur.


== Exemple

``````matlab
isproper(tf([1 2], [1 3]))
isproper(tf([1 2 3], [1 3]))
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.dss>)[dss];, #nlink(<control_system:1_dynamic_system_models.order>)[order];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
