# yyaxis

Crée ou sélectionne un axe avec deux axes y.

## 📝 Syntaxe

- yyaxis left
- yyaxis right
- yyaxis(ax, 'left')
- yyaxis(ax, 'right')

## 📥 Argument d'entrée

- 'left' - Active le cote gauche. Les nouveaux traces sont ajoutés à l'axe y de gauche.
- 'right' - Active le cote droit. Les nouveaux traces sont ajoutés à l'axe y de droite.
- ax - Axe cible : axes.

## 📄 Description


<b>yyaxis</b> crée un graphique avec deux axes y et sélectionne le cote actif. Si l'axe courant n'a pas encore deux axes y, un second est ajouté ; s'il n'y a pas d'axe courant, il est créé. 

Les deux cotes partagent le même axe x mais chacun possède ses propres limites, couleur, échelle, direction, graduations, étiquette et enfants. Les propriétés dont le nom commence par <b>Y</b> (comme <b>YLim</b>, <b>YColor</b> ou <b>YLabel</b>) s'appliquent uniquement au cote actif. Interrogez <b>YAxisLocation</b> pour savoir quel cote est actif. 

Par défaut, la règle de gauche utilise la première couleur du <b>ColorOrder</b> de l'axe et la règle de droite la deuxième couleur. 

Les deux règles sont aussi disponibles comme objets via la propriété <b>YAxis</b> de l'axe : <b>YAxis(1)</b> est la règle de gauche et <b>YAxis(2)</b> la règle de droite, quel que soit le cote actif. 

<b>cla reset</b> supprime le second axe y et revient à un seul axe y.

## 💡 Exemple



```matlab
f = figure();
x = linspace(0, 10);
yyaxis left
plot(x, sin(x))
ylabel('cote gauche')
yyaxis right
plot(x, 100 * cos(x))
ylabel('cote droit')

```
<img src="yyaxis.svg" align="middle"/>


## 🔗 Voir aussi

[hold](../../../graphics/2_graphics_objects/1_object_management/hold.md), [axis](../../../graphics/3_labels_styling/1_axes_appearance/axis.md), [ylabel](../../../graphics/3_labels_styling/4_labels_annotations/ylabel.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
