# ztickformat

Définir ou obtenir le format des étiquettes de l'axe des z.

## 📝 Syntaxe

- ztickformat(fmt)
- fmt = ztickformat()
- ztickformat(ax, ...)

## 📥 Argument d'entrée

- fmt - Spécificateur de format : une conversion de type sprintf ou un mot-clé prédéfini.
- ax - Axes cibles. Par défaut, les axes courants.

## 📤 Argument de sortie

- fmt - Format courant des étiquettes.

## 📄 Description


<b>ztickformat</b> définit ou obtient le format des étiquettes de l'axe des z des axes courants. 

Le format s'applique aux étiquettes générées automatiquement. 

Le format est une conversion de type sprintf (par exemple <b>%.2f</b> ou <b>%g</b>) appliquée à chaque valeur numérique de graduation. Les mots-clés prédéfinis <b>usd</b>, <b>eur</b>, <b>gbp</b>, <b>jpy</b>, <b>degrees</b> et <b>percentage</b> sont également acceptés. Les étiquettes personnalisées définies avec zticklabels ont priorité sur le format.

## 💡 Exemple

Formater les étiquettes de l'axe des z.

```matlab

t = linspace(0, 10, 50);
plot3(sin(t), cos(t), t / 4);
ztickformat('%.1f');

```


## 🔗 Voir aussi

[zticks](../../../graphics/3_labels_styling/1_axes_appearance/zticks.md), [zticklabels](../../../graphics/3_labels_styling/1_axes_appearance/zticklabels.md), [xtickformat](../../../graphics/3_labels_styling/1_axes_appearance/xtickformat.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
