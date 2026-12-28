#import "../nelson_help.typ": *

= lognrnd <statistics:2_probability_distributions.lognrnd>

Nombres aléatoires lognormaux

== Syntaxe

- #raw("r = lognrnd(mu, sigma)");
- #raw("r = lognrnd(mu, sigma, sz)");
- #raw("r = lognrnd(mu, sigma, sz1, ..., szN)");

== Argument d'entrée

/ mu: scalaire réel ou tableau : moyenne des valeurs logarithmiques.
/ sigma: scalaire non négatif ou tableau : écart-type des valeurs logarithmiques.
/ sz: vecteur de taille ou scalaires de taille pour la sortie.

== Argument de sortie

/ r: tableau : valeurs aléatoires.

== Description

#strong[lognrnd]; génère des nombres aléatoires lognormaux avec le générateur global de Nelson.

 Les paramètres scalaires sont étendus a la taille demandée. Les écarts-types négatifs produisent des valeurs NaN.


== Exemple

``````matlab
rng(0);
r = lognrnd(0, 1, [2 3]);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.lognpdf>)[lognpdf];, #nlink(<statistics:2_probability_distributions.lognstat>)[lognstat];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
