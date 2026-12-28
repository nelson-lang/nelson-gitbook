#import "../nelson_help.typ": *

= freqspace <signal_processing:4_digital_filters.freqspace>

Espacement fréquentiel pour les réponses en fréquence.

== Syntaxe

- #raw("f = freqspace(n)");
- #raw("f = freqspace(n, 'whole')");
- #raw("[f1, f2] = freqspace(n)");
- #raw("[f1, f2] = freqspace([m n])");
- #raw("[x, y] = freqspace(..., 'meshgrid')");

== Argument d'entrée

/ n: nombre de points : un scalaire positif, ou #strong[\[m n\]]; pour une réponse 2-D.
/ 'whole': renvoie #strong[n]; points sur tout le cercle unité.
/ 'meshgrid': renvoie des grilles 2-D au lieu de vecteurs.

== Argument de sortie

/ f: fréquences normalisées, 1 étant la fréquence de Nyquist.
/ f1, f2: vecteurs (ou grilles) de fréquences le long des colonnes et des lignes.

== Description

#strong[f \= freqspace(n)]; renvoie #strong[(0:floor(n\/2)) \* 2\/n];, et #strong[f \= freqspace(n, 'whole')]; renvoie #strong[(0:n-1) \* 2\/n];.

 #strong[\[f1, f2\] \= freqspace(n)]; renvoie des fréquences centrées #strong[((0:n-1) - floor(n\/2)) \* 2\/n]; pour une réponse 2-D. Avec #strong[\[m n\]];, #strong[f1]; a #strong[n]; points et #strong[f2]; a #strong[m]; points.


== Exemple

``````matlab
freqspace(8)
[f1, f2] = freqspace([3 4])
``````


== Voir aussi

#nlink(<signal_processing:4_digital_filters.freqz>)[freqz];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
