#import "../../nelson_help.typ": *

= bubblesize <graphics:1_plots.4_data_distribution_plots.bubblesize>

Définit ou retourne la plage des diamètres affichés des bulles.

== Syntaxe

- #raw("bubblesize(range)");
- #raw("bubblesize(ax, range)");
- #raw("range = bubblesize()");

== Argument d'entrée

/ range: Vecteur positif a deux éléments \[min max\], en points.
/ ax: Axes cible. Si omis, les axes courants sont utilisés.

== Argument de sortie

/ range: Plage courante des diamètres affichés des bulles.

== Description

#strong[bubblesize]; contrôle les diamètres minimum et maximum affichés des bulles dans les axes.


== Exemple

Réduire les tailles de bulles.

``````matlab
figure();
bubblechart(1:3, [2 4 6], [10 100 1000]);
bubblesize([5 30]);
``````


#align(center)[#image("bubblesize_1.svg")]

== Voir aussi

#nlink(<graphics:1_plots.4_data_distribution_plots.bubblechart>)[bubblechart];, #nlink(<graphics:1_plots.4_data_distribution_plots.bubblelim>)[bubblelim];.

// Auteur: Allan CORNET
