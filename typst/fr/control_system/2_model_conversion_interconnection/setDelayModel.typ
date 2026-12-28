#import "../nelson_help.typ": *

= setDelayModel <control_system:2_model_conversion_interconnection.setDelayModel>

Crée un modèle avec des retards internes.

== Syntaxe

- #raw("sys = setDelayModel(H, tau)");
- #raw("sys = setDelayModel(A, B1, B2, C1, C2, D11, D12, D21, D22, tau)");

== Argument d'entrée

/ H: modèle sans retard. Ses dernières entrées et sorties sont reliées par les retards.
/ tau: vecteur des retards internes.
/ A, ..., D22: matrices du modèle sans retard.

== Argument de sortie

/ sys: un modèle #strong[ss];.

== Description

#strong[setDelayModel]; est l'inverse de #strong[getDelayModel];.


== Exemple

``````matlab
H = ss(-1, [1 1], [1; -1], zeros(2));
sys = setDelayModel(H, 0.5);
sys.InternalDelay
``````


== Voir aussi

#nlink(<control_system:2_model_conversion_interconnection.getDelayModel>)[getDelayModel];, #nlink(<control_system:1_dynamic_system_models.hasInternalDelay>)[hasInternalDelay];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
