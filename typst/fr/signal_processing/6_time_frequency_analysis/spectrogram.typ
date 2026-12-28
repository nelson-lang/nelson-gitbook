#import "../nelson_help.typ": *

= spectrogram <signal_processing:6_time_frequency_analysis.spectrogram>

Spectrogramme par transformées de Fourier locales.

== Syntaxe

- #raw("[S, F, T] = spectrogram(X)");
- #raw("[S, F, T, P] = spectrogram(X, window, noverlap, NFFT, Fs)");

== Argument d'entrée

/ X: signal d'entrée.
/ window: vecteur de fenêtre ou longueur.
/ noverlap: nombre d'échantillons de recouvrement.
/ NFFT: longueur de FFT.
/ Fs: fréquence d'échantillonnage.

== Argument de sortie

/ S: spectre local complexe.
/ F: vecteur de fréquences.
/ T: vecteur de temps.
/ P: estimation de densité spectrale de puissance.

== Description

#strong[spectrogram]; découpe le signal en segments fenêtres recouvrants et calcule une FFT pour chaque segment.


== Exemples

``````matlab

[s, f, t] = spectrogram(sin((0:255)' * 0.1), 64, 32, 128, 10);

``````

Afficher le spectrogramme (transformée de Fourier a court terme).

``````matlab
spectrogram(sin((0:255)' * 0.1), 64, 32, 128, 10);
``````


#align(center)[#image("spectrogram.svg")]

== Voir aussi

#nlink(<signal_processing:6_time_frequency_analysis.stft>)[stft];, #nlink(<signal_processing:5_spectral_analysis.periodogram>)[periodogram];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
