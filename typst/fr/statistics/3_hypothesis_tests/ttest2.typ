#import "../nelson_help.typ": *

= ttest2 <statistics:3_hypothesis_tests.ttest2>

Test t a deux échantillons

== Syntaxe

- #raw("h = ttest2(x, y)");
- #raw("h = ttest2(x, y, 'Alpha', alpha)");
- #raw("h = ttest2(x, y, 'Tail', tail)");
- #raw("h = ttest2(x, y, 'Vartype', vartype)");
- #raw("h = ttest2(x, y, 'Dim', dim)");
- #raw("[h, p, ci, stats] = ttest2(...)");

== Argument d'entrée

/ x: tableau numérique réel : premier échantillon.
/ y: tableau numérique réel : second échantillon.
/ alpha: scalaire dans (0,1), 0.05 par défaut : niveau de signification.
/ tail: 'both', 'right' ou 'left'.
/ vartype: 'equal' par défaut ou 'unequal' pour le test de Welch.
/ dim: entier positif : dimension de calcul.

== Argument de sortie

/ h: tableau logique : décision du test.
/ p: tableau : p-values.
/ ci: tableau a 2 lignes : intervalles de confiance de la différence moyenne.
/ stats: structure avec les champs tstat, df et sd.

== Description

#strong[ttest2]; effectue un test t a deux échantillons le long de la première dimension non singleton sauf si #strong[Dim]; est spécifié.

 Les valeurs NaN sont ignorées indépendamment dans chaque échantillon testé.


== Exemple

``````matlab
x = [10 11 13 15 18];
y = [7 8 8 9];
[h, p, ci, stats] = ttest2(x, y, 'Vartype', 'unequal', 'Tail', 'right');
``````


== Voir aussi

#nlink(<statistics:3_hypothesis_tests.ttest>)[ttest];, #nlink(<statistics:1_descriptive_statistics_visualization.mean>)[mean];, #nlink(<statistics:1_descriptive_statistics_visualization.std>)[std];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
