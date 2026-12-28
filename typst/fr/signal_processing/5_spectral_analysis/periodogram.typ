#import "../nelson_help.typ": *

= periodogram <signal_processing:5_spectral_analysis.periodogram>

Estimation de densité spectrale de puissance par périodogramme.

== Syntaxe

- #raw("[Pxx, F] = periodogram(X)");
- #raw("[Pxx, F] = periodogram(X, WINDOW, NFFT, Fs)");
- #raw("[Pxx, F] = periodogram(..., FREQRANGE)");
- #raw("[Pxx, F] = periodogram(..., SPECTRUMTYPE)");

== Argument d'entrée

/ X: signal d'entrée.
/ WINDOW: vecteur de fenêtre ou longueur.
/ NFFT: longueur de FFT.
/ Fs: fréquence d'échantillonnage.
/ FREQRANGE: "onesided", "twosided", "centered", "half" ou "whole". "half" est traité comme "onesided" et "whole" comme "twosided".
/ SPECTRUMTYPE: "psd" ou "power".

== Argument de sortie

/ Pxx: estimation de densité spectrale de puissance ou de spectre de puissance.
/ F: vecteur de fréquences.

== Description

#strong[periodogram]; estime la répartition de puissance d'un signal en fréquence.


== Exemples

``````matlab

[pxx, f] = periodogram(sin((0:127)' * 0.1), [], 128, 10);

``````

Tracer l'estimation de la densité spectrale de puissance.

``````matlab
periodogram(sin((0:127)' * 0.1), [], 128, 10);
``````


#align(center)[#image("periodogram.svg")]

== Voir aussi

#nlink(<signal_processing:5_spectral_analysis.pwelch>)[pwelch];, #nlink(<signal_processing:6_time_frequency_analysis.spectrogram>)[spectrogram];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
