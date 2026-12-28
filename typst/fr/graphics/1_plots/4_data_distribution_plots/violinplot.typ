#import "../../nelson_help.typ": *

= violinplot <graphics:1_plots.4_data_distribution_plots.violinplot>

Afficher des distributions sous forme de violons.

== Syntaxe

- #raw("violinplot(y)");
- #raw("violinplot(xgroupdata, y)");
- #raw("violinplot('EvaluationPoints', evalPoints, 'DensityValues', densityValues)");
- #raw("violinplot(..., propertyName, propertyValue)");
- #raw("h = violinplot(...)");

== Description

#strong[violinplot]; affiche des distributions sous forme de violons et retourne un ou plusieurs objets graphiques #strong[violinplot];.

 Pour des données vectorielles, l'objet retourne conservé #strong[XData]; comme positions de groupe et #strong[YData]; comme valeurs originales. Pour une matrice, un objet est retourné par colonne.

 Avec #strong[EvaluationPoints]; et #strong[DensityValues]; sans données, #strong[violinplot]; trace des densités précalculées: un violon par colonne, aux positions 1, 2, ... Les deux arguments sont alors requis, et ils ne peuvent pas être combinés avec des données.

 Chaque violon trace une estimation de densité par noyau gaussien de ses valeurs, évaluée sur 100 points de min(y) - 3h a max(y) + 3h. La largeur de bande suit la règle de référence normale avec une échelle robuste : h \= (MAD \/ 0.6745) \* (4 \/ (3 n))^(1\/5), ou MAD est l'écart absolu median. Si la MAD est nulle, l'étendue des données sert d'échelle, et des données constantes utilisent h \= 1.

 La page #nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.violinplot.properties>)[proprietes violinplot]; liste les propriétés d'objet prises en charge.


== Exemple

Afficher des distributions groupées.

``````matlab
violinplot([1 1 1 2 2 2], [1 2 2 3 4 5]);
``````


#align(center)[#image("violinplot_1.svg")]

== Voir aussi

#nlink(<graphics:1_plots.4_data_distribution_plots.boxchart>)[boxchart];, #nlink(<graphics:2_graphics_objects.4_properties.nelson.graphics.violinplot.properties>)[proprietes violinplot];.
