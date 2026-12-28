#import "../nelson_help.typ": *

= ztest <statistics:3_hypothesis_tests.ztest>

Test z pour une moyenne avec écart type connu

== Syntaxe

- #raw("h = ztest(x, m, sigma)");
- #raw("h = ztest(x, m, sigma, 'Alpha', alpha)");
- #raw("h = ztest(x, m, sigma, 'Tail', tail)");
- #raw("h = ztest(x, m, sigma, 'Dim', dim)");
- #raw("[h, p, ci, zval] = ztest(...)");

== Argument d'entrée

/ x: tableau numérique réel : données d'échantillon.
/ m: scalaire réel : moyenne supposée.
/ sigma: scalaire réel positif : écart type connu.
/ alpha: scalaire dans (0,1), 0.05 par défaut : niveau de signification.
/ tail: 'both', 'right' ou 'left'.
/ dim: entier positif : dimension de calcul.

== Argument de sortie

/ h: tableau logique : décision du test.
/ p: tableau : p-values.
/ ci: tableau a 2 lignes : intervalles de confiance de la moyenne.
/ zval: tableau : statistiques z.

== Description

#strong[ztest]; effectue un test z le long de la première dimension non singleton sauf si #strong[Dim]; est spécifié.

 Les valeurs NaN sont ignorées dans chaque tranche testée.


== Exemple

``````matlab
x = [72 75 77 70 74 76];
[h, p, ci, zval] = ztest(x, 75, 10);
[h2, p2] = ztest(x, 72, 10, 'Tail', 'right');
``````


== Voir aussi

#nlink(<statistics:3_hypothesis_tests.ttest>)[ttest];, #nlink(<statistics:2_probability_distributions.normcdf>)[normcdf];, #nlink(<statistics:2_probability_distributions.norminv>)[norminv];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
