#import "../nelson_help.typ": *

= getDelayModel <control_system:2_model_conversion_interconnection.getDelayModel>

Sépare les retards internes d'un modèle.

== Syntaxe

- #raw("[H, tau] = getDelayModel(sys)");
- #raw("[A, B1, B2, C1, C2, D11, D12, D21, D22, E, tau] = getDelayModel(sys)");

== Argument d'entrée

/ sys: un modèle #strong[ss];.

== Argument de sortie

/ H: modèle sans retard, avec une entrée et une sortie de plus par retard interne.
/ tau: vecteur des retards internes.
/ A, ..., E: matrices du modèle sans retard.

== Description

#strong[sys]; est #strong[H]; dont les dernières sorties sont reliées aux dernières entrées par les retards #strong[tau];.


== Exemple

``````matlab
sys = feedback(ss(-1, 1, 1, 0, 'InputDelay', 0.5), 1);
[H, tau] = getDelayModel(sys);
size(H)
tau
``````


== Voir aussi

#nlink(<control_system:2_model_conversion_interconnection.setDelayModel>)[setDelayModel];, #nlink(<control_system:1_dynamic_system_models.hasInternalDelay>)[hasInternalDelay];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
