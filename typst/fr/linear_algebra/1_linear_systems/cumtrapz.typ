#import "../nelson_help.typ": *

= cumtrapz <linear_algebra:1_linear_systems.cumtrapz>

Intégration numérique cumulative par la méthode des trapezes.

== Syntaxe

- #raw("Z = cumtrapz(Y)");
- #raw("Z = cumtrapz(X, Y)");
- #raw("Z = cumtrapz(Y, dim)");
- #raw("Z = cumtrapz(X, Y, dim)");

== Argument d'entrée

/ Y: vecteur ou matrice (réel ou single)
/ X: espacement des points : vecteur
/ dim: dimension : entier positif scalaire

== Argument de sortie

/ Z: intégrale cumulative : même taille que Y.

== Description

#strong[cumtrapz(Y)]; calcule l'intégrale cumulative de #strong[Y]; par la méthode des trapezes avec un espacement unitaire, selon la première dimension non singulière.

 #strong[cumtrapz(X, Y)]; intègre #strong[Y]; par rapport aux coordonnées données par #strong[X];.

 Le résultat a la même taille que #strong[Y];, et sa première valeur selon la dimension de travail vaut #strong[0];.


== Exemple

``````matlab
x = 0:0.1:pi;
Z = cumtrapz(x, sin(x))
``````


== Voir aussi

#nlink(<linear_algebra:1_linear_systems.trapz>)[trapz];, #nlink(<data_analysis:cumsum>)[cumsum];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
