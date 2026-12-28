#import "../nelson_help.typ": *

= cheby2 <signal_processing:4_digital_filters.cheby2>

Conception de filtre numérique Chebyshev type II.

== Syntaxe

- #raw("[B, A] = cheby2(N, Rs, Wn)");
- #raw("[B, A] = cheby2(N, Rs, Wn, type)");
- #raw("[Z, P, K] = cheby2(...)");

== Argument d'entrée

/ N: ordre du filtre.
/ Rs: atténuation de bande atténuée en dB.
/ Wn: fréquence de coupure normalisée ou paire de fréquences.
/ type: type de filtre.

== Argument de sortie

/ B, A: coefficients de fonction de transfert.
/ Z, P, K: représentation zéros-pôles-gain.

== Description

#strong[cheby2]; conçoit des filtres numériques Chebyshev type II passe-bas, passe-haut, passe-bande et coupe-bande.


== Exemple

``````matlab

[b, a] = cheby2(3, 40, 0.25);

``````


== Voir aussi

#nlink(<signal_processing:4_digital_filters.cheby1>)[cheby1];, #nlink(<signal_processing:4_digital_filters.ellip>)[ellip];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
