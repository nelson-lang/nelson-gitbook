#import "../nelson_help.typ": *

= stft <signal_processing:6_time_frequency_analysis.stft>

Transformée de Fourier court terme.

== Syntaxe

- #raw("[S, F, T] = stft(X)");
- #raw("[S, F, T] = stft(X, Fs)");
- #raw("[S, F, T] = stft(X, Fs, 'Window', window, 'OverlapLength', overlap, 'FFTLength', nfft)");
- #raw("[S, F, T] = stft(..., 'FrequencyRange', range)");

== Argument d'entrée

/ X: vecteur d'entrée.
/ Fs: fréquence d'échantillonnage. La valeur par défaut vaut 1.
/ window: fenêtre d'analyse. La valeur par défaut vaut hamming(128).
/ overlap: longueur de recouvrement. Elle doit être inférieure à la longueur de la fenêtre.
/ nfft: longueur FFT. Elle doit être supérieure ou égale à la longueur de la fenêtre.
/ range: plage de fréquences : 'centered', 'twosided' ou 'onesided'.

== Argument de sortie

/ S: matrice de transformée court terme.
/ F: vecteur de fréquences.
/ T: vecteur de temps.

== Description

#strong[stft]; découpe le vecteur d'entrée en trames fenêtrées recouvrantes puis calcule une FFT par trame. La sortie peut être centrée, bilaterale ou unilaterale.


== Exemples

``````matlab

[s, f, t] = stft(sin((0:31)' * 0.2), 10, 'Window', hamming(8), 'OverlapLength', 4, 'FFTLength', 16, 'FrequencyRange', 'onesided');

``````

Afficher la transformée de Fourier a court terme.

``````matlab
stft(sin((0:127)' * 0.2), 10, 'Window', hamming(16), 'OverlapLength', 8, 'FFTLength', 32, 'FrequencyRange', 'onesided');
``````


#align(center)[#image("stft.svg")]

== Voir aussi

#nlink(<signal_processing:6_time_frequency_analysis.istft>)[istft];, #nlink(<signal_processing:6_time_frequency_analysis.spectrogram>)[spectrogram];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
