#import "../nelson_help.typ": *

= norminv <statistics:2_probability_distributions.norminv>

Inverse de la fonction de répartition normale

== Syntaxe

- #raw("x = norminv(p)");
- #raw("x = norminv(p, mu, sigma)");
- #raw("[x, xLo, xUp] = norminv(p, mu, sigma, pCov)");
- #raw("[x, xLo, xUp] = norminv(p, mu, sigma, pCov, alpha)");

== Argument d'entrée

/ p: scalaire réel ou tableau : probabilités.
/ mu: scalaire réel ou tableau, 0 par défaut : moyenne.
/ sigma: scalaire réel positif ou tableau, 1 par défaut : écart-type.
/ pCov: matrice de covariance 2-par-2 pour les paramètres estimes.
/ alpha: scalaire dans (0,1), 0.05 par défaut : niveau de signification.

== Argument de sortie

/ x: scalaire ou tableau : quantiles.
/ xLo: borne inférieure de confiance.
/ xUp: borne supérieure de confiance.

== Description

#strong[norminv]; évalue les quantiles de la loi normale.

 Les probabilités hors de \[0,1\] retournent NaN. Les probabilités 0 et 1 retournent les bornes infinies.


== Exemple

``````matlab
p = [0.025 0.5 0.975];
x = norminv(p);
[x, xLo, xUp] = norminv(0.5, 0, 1, [0.04 0; 0 0.01]);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.normcdf>)[normcdf];, #nlink(<statistics:2_probability_distributions.normrnd>)[normrnd];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
