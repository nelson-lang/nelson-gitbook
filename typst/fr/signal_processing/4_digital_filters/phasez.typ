#import "../nelson_help.typ": *

= phasez <signal_processing:4_digital_filters.phasez>

Réponse en phase d'un filtre numérique.

== Syntaxe

- #raw("[P, W] = phasez(B, A)");
- #raw("[P, W] = phasez(B, A, N)");
- #raw("[P, F] = phasez(B, A, N, Fs)");
- #raw("[P, W] = phasez(B, A, N, 'whole')");
- #raw("[P, F] = phasez(B, A, N, Fs, 'whole')");

== Argument d'entrée

/ B: coefficients du numérateur.
/ A: coefficients du dénominateur.
/ N: nombre de fréquences.
/ Fs: fréquence d'échantillonnage.

== Argument de sortie

/ P: phase déroulée.
/ W, F: vecteur de fréquences.

== Description

#strong[phasez]; calcule la phase déroulée de la réponse fréquentielle retournée par freqz.


== Exemple

``````matlab

[p, w] = phasez([1 1], 1, 16);

``````


== Voir aussi

#nlink(<signal_processing:4_digital_filters.freqz>)[freqz];, #nlink(<signal_processing:4_digital_filters.grpdelay>)[grpdelay];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
