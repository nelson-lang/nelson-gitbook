# xticklabels

Définir ou obtenir les étiquettes de l'axe des x.

## 📝 Syntaxe

- labels = xticklabels()
- xticklabels(labels)
- xticklabels('auto')
- xticklabels('manual')
- m = xticklabels('mode')
- xticklabels(ax, ...)

## 📥 Argument d'entrée

- labels - Tableau de cellules de chaînes ou tableau de chaînes des étiquettes de l'axe des x.
- 'auto' - Active les étiquettes automatiques de l'axe des x.
- 'manual' - Fige les étiquettes courantes de l'axe des x.
- 'mode' - Retourne le mode des étiquettes de l'axe des x.
- ax - Axes cibles. Par défaut, les axes courants.

## 📤 Argument de sortie

- labels - Tableau de cellules de chaînes des étiquettes de l'axe des x.
- m - 'auto' ou 'manual'.

## 📄 Description


<b>xticklabels</b> obtient ou définit les étiquettes de l'axe des x des axes courants. 

Spécifier des étiquettes bascule le mode des étiquettes de l'axe des x sur <b>manual</b>.

## 💡 Exemple

Définir les étiquettes de l'axe des x.

```matlab

bar([10 20 30 41]);
xticks(1:4);
xticklabels({'A','B','C','D'});
labels = xticklabels()

```


## 🔗 Voir aussi

[xticks](../../../graphics/3_labels_styling/1_axes_appearance/xticks.md), [xtickangle](../../../graphics/3_labels_styling/1_axes_appearance/xtickangle.md), [yticklabels](../../../graphics/3_labels_styling/1_axes_appearance/yticklabels.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
