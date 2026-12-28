# violinplot

Afficher des distributions sous forme de violons.

## 📝 Syntaxe

- violinplot(y)
- violinplot(xgroupdata, y)
- violinplot('EvaluationPoints', evalPoints, 'DensityValues', densityValues)
- violinplot(..., propertyName, propertyValue)
- h = violinplot(...)

## 📄 Description


<b>violinplot</b> affiche des distributions sous forme de violons et retourne un ou plusieurs objets graphiques <b>violinplot</b>. 

Pour des données vectorielles, l'objet retourne conservé <b>XData</b> comme positions de groupe et <b>YData</b> comme valeurs originales. Pour une matrice, un objet est retourné par colonne. 

Avec <b>EvaluationPoints</b> et <b>DensityValues</b> sans données, <b>violinplot</b> trace des densités précalculées: un violon par colonne, aux positions 1, 2, ... Les deux arguments sont alors requis, et ils ne peuvent pas être combinés avec des données. 

Chaque violon trace une estimation de densité par noyau gaussien de ses valeurs, évaluée sur 100 points de min(y) - 3h a max(y) + 3h. La largeur de bande suit la règle de référence normale avec une échelle robuste : h = (MAD / 0.6745) \* (4 / (3 n))^(1/5), ou MAD est l'écart absolu median. Si la MAD est nulle, l'étendue des données sert d'échelle, et des données constantes utilisent h = 1. 

La page [proprietes violinplot](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.violinplot.properties.md) liste les propriétés d'objet prises en charge.

## 💡 Exemple

Afficher des distributions groupées.

```matlab
violinplot([1 1 1 2 2 2], [1 2 2 3 4 5]);
```
<img src="violinplot_1.svg" align="middle"/>


## 🔗 Voir aussi

[boxchart](../../../graphics/1_plots/4_data_distribution_plots/boxchart.md), [proprietes violinplot](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.violinplot.properties.md).