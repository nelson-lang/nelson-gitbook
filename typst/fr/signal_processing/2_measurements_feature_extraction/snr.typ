#import "../nelson_help.typ": *

= snr <signal_processing:2_measurements_feature_extraction.snr>

Rapport signal sur bruit.

== Syntaxe

- #raw("R = snr(X)");
- #raw("R = snr(X, Noise)");
- #raw("R = snr(X, Fs)");
- #raw("[R, NoisePower] = snr(...)");

== Argument d'entrée

/ X: signal.
/ Noise: signal de bruit de mêmes dimensions que X.
/ Fs: fréquence d'échantillonnage pour l'estimation spectrale du SNR.

== Argument de sortie

/ R: rapport en décibels.
/ NoisePower: estimation linéaire de la puissance de bruit avec un bruit direct, ou puissance de bruit en décibels avec l'estimation spectrale.

== Description

#strong[snr]; calcule un rapport signal sur bruit direct lorsqu'un vecteur de bruit est fourni. Avec une fréquence d'échantillonnage scalaire, il estime le SNR sinusoidal depuis le spectre.


== Exemple

``````matlab

[r, n] = snr([1 1 1], [0.1 0.1 0.1]);

``````


== Voir aussi

#nlink(<signal_processing:2_measurements_feature_extraction.thd>)[thd];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
