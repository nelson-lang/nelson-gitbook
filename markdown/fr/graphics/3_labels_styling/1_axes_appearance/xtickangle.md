# xtickangle

Faire pivoter les étiquettes de l'axe des x.

## 📝 Syntaxe

- xtickangle(angle)
- angle = xtickangle()
- xtickangle(ax, ...)

## 📥 Argument d'entrée

- angle - Angle de rotation en degrés, spécifie sous la forme d'un scalaire numérique.
- ax - Axes cibles. Par défaut, les axes courants.

## 📤 Argument de sortie

- angle - Angle de rotation courant en degrés.

## 📄 Description


<b>xtickangle</b> fait pivoter les étiquettes de l'axe des x des axes courants de l'angle indiqué. 

Un angle positif fait pivoter les étiquettes dans le sens anti-horaire ; un angle négatif dans le sens horaire.

## 💡 Exemple

Faire pivoter les étiquettes de l'axe des x de 45 degrés.

```matlab

bar([10 20 30 41]);
xticklabels({'January','February','March','April'});
xtickangle(45);

```


## 🔗 Voir aussi

[xticks](../../../graphics/3_labels_styling/1_axes_appearance/xticks.md), [xticklabels](../../../graphics/3_labels_styling/1_axes_appearance/xticklabels.md), [ytickangle](../../../graphics/3_labels_styling/1_axes_appearance/ytickangle.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
