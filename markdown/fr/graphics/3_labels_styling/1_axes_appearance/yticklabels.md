# yticklabels

Définir ou interroger les étiquettes des graduations de l'axe y.

## 📝 Syntaxe

- yticklabels(labels)
- yticklabels('auto')
- yticklabels('manual')
- mode = yticklabels('mode')
- labels = yticklabels
- yticklabels(ax, ...)
- labels = yticklabels(ax)

## 📥 Argument d'entrée

- labels - tableau de chaînes, cellule de vecteurs de caractères, ou vecteur de caractères utilisé comme étiquettes de graduations de l'axe y.
- ax - objet axes cible. S'il est omis, les axes courants sont utilisés.

## 📤 Argument de sortie

- labels - étiquettes courantes des graduations de l'axe y.
- mode - mode courant des étiquettes de l'axe y : 'auto' ou 'manual'.

## 📄 Description


<b>yticklabels</b> définit ou interroge la propriété <b>YTickLabel</b> des axes. 

Affecter des étiquettes passe <b>YTickLabelMode</b> a <b>manual</b>. Utiliser <b>yticklabels('auto')</b> pour revenir aux étiquettes automatiques.

## 💡 Exemples

Définir les étiquettes de l'axe y pour un diagramme en barres horizontales.

```matlab
f = figure();
barh([10 20 30 41]);
yticklabels({'April', 'May', 'June', 'July'});

```
<img src="yticklabels_1.svg" align="middle"/>
Définir des étiquettes sur des axes spécifiés et interroger le mode.

```matlab
f = figure();
ax = axes('Parent', f);
plot(ax, 1:4, [2 4 3 5]);
ax.YTick = 2:5;
yticklabels(ax, ["low"; "mid"; "high"; "top"]);
mode = yticklabels(ax, 'mode')

```


## 🔗 Voir aussi

[axes](../../../graphics/2_graphics_objects/1_object_management/axes.md), [barh](../../../graphics/1_plots/6_discrete_data_plots/barh.md).
<!--
## 👤 Auteur

Allan CORNET
-->
