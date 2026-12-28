#import "../nelson_help.typ": *

= binoinv <statistics:2_probability_distributions.binoinv>

Fonction de répartition inverse binomiale

== Syntaxe

- #raw("x = binoinv(y, n, p)");

== Argument d'entrée

/ y: tableau numérique réel de probabilités.
/ n: nombre entier non négatif d'essais.
/ p: probabilité de succès dans \[0,1\].

== Argument de sortie

/ x: plus petites valeurs entières dont les probabilités cumulées sont au moins y.

== Description

#strong[binoinv]; calcule les probabilités inversés de queue inférieure binomiale.


== Exemple

``````matlab
y = [0.025 0.5 0.975];
x = binoinv(y, 10, 0.4);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.binocdf>)[binocdf];, #nlink(<statistics:2_probability_distributions.binopdf>)[binopdf];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
