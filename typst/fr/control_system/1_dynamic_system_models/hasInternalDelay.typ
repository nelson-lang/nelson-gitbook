#import "../nelson_help.typ": *

= hasInternalDelay <control_system:1_dynamic_system_models.hasInternalDelay>

Vérifie si un modèle a des retards internes.

== Syntaxe

- #raw("res = hasInternalDelay(sys)");

== Argument d'entrée

/ sys: un modèle LTI.

== Argument de sortie

/ res: vrai si le modèle a des retards internes.

== Description

Les retards internes apparaissent dans les modèles #strong[ss];, par exemple quand une boucle avec un retard est fermée.


== Exemple

``````matlab
sys = feedback(ss(-1, 1, 1, 0, 'InputDelay', 1), 1);
hasInternalDelay(sys)
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.hasdelay>)[hasdelay];, #nlink(<control_system:2_model_conversion_interconnection.getDelayModel>)[getDelayModel];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
