#import "../nelson_help.typ": *

= fir2 <signal_processing:4_digital_filters.fir2>

Conception de filtre FIR par échantillonnage fréquentiel.

== Syntaxe

- #raw("B = fir2(N, F, M)");
- #raw("B = fir2(N, F, M, window)");

== Argument d'entrée

/ N: ordre du filtre.
/ F: points de fréquence normalises.
/ M: amplitudes désirées.
/ window: vecteur de fenêtre.

== Argument de sortie

/ B: coefficients FIR du numérateur.

== Description

#strong[fir2]; conçoit un filtre FIR a phase linéaire depuis une réponse fréquentielle arbitraire.


== Exemple

``````matlab

b = fir2(16, [0 0.4 0.6 1], [1 1 0 0]);

``````


== Voir aussi

#nlink(<signal_processing:4_digital_filters.fir1>)[fir1];, #nlink(<signal_processing:4_digital_filters.freqz>)[freqz];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
