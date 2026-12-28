#import "../nelson_help.typ": *

= pade <control_system:2_model_conversion_interconnection.pade>

Approximation rationnelle des retards.

== Syntaxe

- #raw("[num, den] = pade(T, N)");
- #raw("[A, B, C, D] = pade(T, N)");
- #raw("sysx = pade(sys, N)");
- #raw("sysx = pade(sys, NU, NY, NINT)");
- #raw("pade(T, N)");

== Argument d'entrée

/ T: retard.
/ N: ordre de l'approximation.
/ sys: modèle en temps continu avec retards.
/ NU, NY, NINT: ordres pour les retards d'entrée, de sortie, et de voie ou internes.

== Argument de sortie

/ num, den: coefficients de l'approximation.
/ A, B, C, D: matrices d'état de l'approximation.
/ sysx: modèle sans retard.

== Description

#strong[pade]; remplace le retard #strong[exp(-T\*s)]; par une fonction rationnelle d'ordre #strong[N];. Un ordre plus élevé est précis à des fréquences plus hautes, mais un ordre très élevé donne des coefficients mal conditionnés.

 Sans argument de sortie, la réponse indicielle et la phase de l'approximation sont tracées.


== Exemple

``````matlab
[num, den] = pade(0.1, 3)
sysx = pade(tf(1, [1 1], 'InputDelay', 0.5), 2)
``````


== Voir aussi

#nlink(<control_system:2_model_conversion_interconnection.padecoef>)[padecoef];, #nlink(<control_system:2_model_conversion_interconnection.absorbDelay>)[absorbDelay];, #nlink(<control_system:1_dynamic_system_models.hasdelay>)[hasdelay];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
