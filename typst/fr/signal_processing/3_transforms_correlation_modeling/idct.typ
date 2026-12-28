#import "../nelson_help.typ": *

= idct <signal_processing:3_transforms_correlation_modeling.idct>

Transformation en cosinus discrète inverse.

== Syntaxe

- #raw("X = idct(Y)");
- #raw("X = idct(Y, N)");
- #raw("X = idct(Y, N, DIM)");

== Argument d'entrée

/ Y: coefficients de la transformation en cosinus discrète.
/ N: longueur de transformation : Y est complété par des zéros ou tronque a la longueur N.
/ DIM: dimension le long de laquelle opérer.

== Argument de sortie

/ X: signal reconstruit (inverse de la DCT-II orthonormale).

== Description

#strong[idct]; calcule l'inverse de la transformation en cosinus discrète de type II orthonormale le long de la première dimension non singleton par défaut. Pour les matrices, chaque colonne est transformée indépendamment.


== Exemple

``````matlab

y = dct([1 2 3 4]);
x = idct(y);

``````


== Voir aussi

#nlink(<signal_processing:3_transforms_correlation_modeling.dct>)[dct];, #nlink(<fftw:ifft>)[ifft];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
