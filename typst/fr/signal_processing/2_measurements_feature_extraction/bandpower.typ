#import "../nelson_help.typ": *

= bandpower <signal_processing:2_measurements_feature_extraction.bandpower>

Estime la puissance d'un signal dans une bande de fréquences.

== Syntaxe

- #raw("P = bandpower(X)");
- #raw("P = bandpower(X, Fs, freqRange)");
- #raw("P = bandpower(Pxx, F, 'psd')");
- #raw("P = bandpower(Pxx, F, freqRange, 'psd')");

== Argument d'entrée

/ X: signal temporel d'entrée.
/ Fs: fréquence d'échantillonnage.
/ freqRange: intervalle de fréquences a deux éléments.
/ Pxx, F: estimation de densité spectrale de puissance et vecteur de fréquences associé.

== Argument de sortie

/ P: puissance moyenne estimée.

== Description

#strong[bandpower]; calcule la puissance temporelle moyenne ou intègre une estimation PSD par approximation rectangulaire. Pour les mesures de bande depuis un signal temporel, un périodogramme fenêtre par Hamming de longueur égale à l'entrée est utilisé.


== Exemple

``````matlab

p = bandpower(sin((0:127)' * 0.1), 10, [0 5]);

``````


== Voir aussi

#nlink(<signal_processing:5_spectral_analysis.periodogram>)[periodogram];, #nlink(<signal_processing:2_measurements_feature_extraction.meanfreq>)[meanfreq];, #nlink(<signal_processing:2_measurements_feature_extraction.medfreq>)[medfreq];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
