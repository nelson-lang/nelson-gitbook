#import "../nelson_help.typ": *

= dct <signal_processing:3_transforms_correlation_modeling.dct>

Transformation en cosinus discrète.

== Syntaxe

- #raw("Y = dct(X)");
- #raw("Y = dct(X, N)");
- #raw("Y = dct(X, N, DIM)");

== Argument d'entrée

/ X: signal ou matrice d'entrée.
/ N: longueur de transformation : X est complété par des zéros ou tronque a la longueur N.
/ DIM: dimension le long de laquelle opérer.

== Argument de sortie

/ Y: coefficients de la transformation en cosinus discrète (DCT-II orthonormale).

== Description

#strong[dct]; calcule la transformation en cosinus discrète de type II orthonormale le long de la première dimension non singleton par défaut. Pour les matrices, chaque colonne est transformée indépendamment.


== Exemple

``````matlab

y = dct([1 2 3 4]);
x = idct(y);

``````


== Voir aussi

#nlink(<signal_processing:3_transforms_correlation_modeling.idct>)[idct];, #nlink(<fftw:fft>)[fft];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
