#import "../nelson_help.typ": *

= medfreq <signal_processing:2_measurements_feature_extraction.medfreq>

Fréquence médiane du spectre d'un signal.

== Syntaxe

- #raw("Fmed = medfreq(X)");
- #raw("Fmed = medfreq(X, Fs)");
- #raw("Fmed = medfreq(Pxx, F)");
- #raw("[Fmed, P] = medfreq(...)");

== Argument d'entrée

/ X: signal temporel d'entrée.
/ Fs: fréquence d'échantillonnage.
/ Pxx, F: estimation de densité spectrale de puissance et vecteur de fréquences associé.

== Argument de sortie

/ Fmed: fréquence qui divise la puissance spectrale en deux parties égales.
/ P: puissance utilisée pour la mesure.

== Description

#strong[medfreq]; calcule la fréquence médiane avec intégration spectrale rectangulaire et interpolation linéaire entre les bordures de bins.


== Exemple

``````matlab

[f, p] = medfreq(sin((0:127)' * 0.1), 10);

``````


== Voir aussi

#nlink(<signal_processing:2_measurements_feature_extraction.meanfreq>)[meanfreq];, #nlink(<signal_processing:2_measurements_feature_extraction.bandpower>)[bandpower];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
