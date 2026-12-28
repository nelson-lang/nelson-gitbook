#import "../nelson_help.typ": *

= normcdf <statistics:2_probability_distributions.normcdf>

Fonction de répartition normale

== Syntaxe

- #raw("p = normcdf(x)");
- #raw("p = normcdf(x, mu, sigma)");
- #raw("p = normcdf(..., 'upper')");
- #raw("[p, pLo, pUp] = normcdf(x, mu, sigma, pCov)");
- #raw("[p, pLo, pUp] = normcdf(x, mu, sigma, pCov, alpha)");

== Argument d'entrée

/ x: scalaire réel ou tableau : valeurs ou évaluer la distribution.
/ mu: scalaire réel ou tableau, 0 par défaut : moyenne.
/ sigma: scalaire réel positif ou tableau, 1 par défaut : écart-type.
/ pCov: matrice de covariance 2-par-2 pour les paramètres estimes.
/ alpha: scalaire dans (0,1), 0.05 par défaut : niveau de signification.

== Argument de sortie

/ p: scalaire ou tableau : probabilités cumulées.
/ pLo: borne inférieure de confiance.
/ pUp: borne supérieure de confiance.

== Description

#strong[normcdf]; évalue la fonction de répartition de la loi normale.

 Les scalaires sont étendus pour correspondre aux tableaux. Une entrée en simple précision donne une sortie en simple précision.


== Exemple

``````matlab
x = [-2 -1 0 1 2];
p = normcdf(x);
upperTail = normcdf(x, 0, 1, 'upper');
[p, pLo, pUp] = normcdf(0, 0, 1, [0.04 0; 0 0.01]);
``````


== Voir aussi

#nlink(<statistics:2_probability_distributions.normpdf>)[normpdf];, #nlink(<statistics:2_probability_distributions.norminv>)[norminv];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
