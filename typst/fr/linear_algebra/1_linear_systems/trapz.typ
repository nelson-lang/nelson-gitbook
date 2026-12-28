#import "../nelson_help.typ": *

= trapz <linear_algebra:1_linear_systems.trapz>

Intégration numérique par la méthode des trapezes.

== Syntaxe

- #raw("Z = trapz(Y)");
- #raw("Z = trapz(X, Y)");
- #raw("Z = trapz(Y, dim)");
- #raw("Z = trapz(X, Y, dim)");

== Argument d'entrée

/ Y: vecteur ou matrice (réel ou single)
/ X: espacement des points : vecteur
/ dim: dimension : entier positif scalaire

== Argument de sortie

/ Z: intégrale : scalaire, vecteur ou matrice.

== Description

#strong[trapz(Y)]; calcule l'intégrale approchée de #strong[Y]; par la méthode des trapezes avec un espacement unitaire, selon la première dimension non singulière.

 #strong[trapz(X, Y)]; intègre #strong[Y]; par rapport aux coordonnées données par #strong[X];.

 Utilisez #strong[dim]; pour intégrer selon une dimension donnée.


== Exemple

``````matlab
x = 0:0.1:pi;
Z = trapz(x, sin(x))
``````


== Voir aussi

#nlink(<linear_algebra:1_linear_systems.cumtrapz>)[cumtrapz];, #nlink(<data_analysis:sum>)[sum];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
