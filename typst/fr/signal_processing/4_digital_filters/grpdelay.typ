#import "../nelson_help.typ": *

= grpdelay <signal_processing:4_digital_filters.grpdelay>

Retard de groupe d'un filtre numérique.

== Syntaxe

- #raw("[Gd, W] = grpdelay(B, A)");
- #raw("[Gd, W] = grpdelay(B, A, N)");
- #raw("[Gd, F] = grpdelay(B, A, N, Fs)");
- #raw("[Gd, W] = grpdelay(B, A, N, 'whole')");
- #raw("[Gd, F] = grpdelay(B, A, N, 'whole', Fs)");

== Argument d'entrée

/ B: coefficients du numérateur.
/ A: coefficients du dénominateur.
/ N: nombre de fréquences.
/ Fs: fréquence d'échantillonnage.

== Argument de sortie

/ Gd: retard de groupe.
/ W, F: vecteur de fréquences.

== Description

#strong[grpdelay]; calcule le retard de groupe à partir de la dérivée fréquentielle de la fonction de transfert.


== Exemple

``````matlab

[gd, w] = grpdelay([1 1], 1, 16);

``````


== Voir aussi

#nlink(<signal_processing:4_digital_filters.phasez>)[phasez];, #nlink(<signal_processing:4_digital_filters.freqz>)[freqz];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
