# datetick

Étiquettes de graduation au format date.

## 📝 Syntaxe

- datetick()
- datetick(tickaxis)
- datetick(tickaxis, dateFormat)
- datetick(..., 'keeplimits')
- datetick(..., 'keepticks')
- datetick(ax, ...)

## 📥 Argument d'entrée

- tickaxis - Axe a étiqueter : 'x' (défaut), 'y' ou 'z'.
- dateFormat - Format de date, donne sous la forme d'une chaîne de format <b>datestr</b> (par exemple 'yyyy') ou d'un numéro de format.
- 'keeplimits' - Conserve les limites courantes de l'axe.
- 'keepticks' - Conserve les positions courantes des graduations.
- ax - Axes cibles. Par défaut, les axes courants.

## 📄 Description


<b>datetick</b> étiquette les graduations d'un axe avec des dates, en traitant les valeurs des graduations comme des numéros de date série (voir <b>datenum</b>). 

Si aucun format n'est donné, un format est choisi selon l'étendue couverte par les graduations. Utilisez <b>keepticks</b> pour conserver les positions des graduations et <b>keeplimits</b> pour conserver les limites.

## 💡 Exemple

Étiqueter l'axe des x avec des années.

```matlab

t = datenum(2000, 1, 1):365:datenum(2010, 1, 1);
plot(t, rand(1, numel(t)));
datetick('x', 'yyyy');

```


## 🔗 Voir aussi

[xticks](../../../graphics/3_labels_styling/1_axes_appearance/xticks.md), [xticklabels](../../../graphics/3_labels_styling/1_axes_appearance/xticklabels.md), [xtickformat](../../../graphics/3_labels_styling/1_axes_appearance/xtickformat.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
