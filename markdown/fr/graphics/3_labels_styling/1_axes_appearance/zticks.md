# zticks

Définir ou obtenir les graduations de l'axe des z.

## 📝 Syntaxe

- ticks = zticks()
- zticks(values)
- zticks('auto')
- zticks('manual')
- m = zticks('mode')
- zticks(ax, ...)

## 📥 Argument d'entrée

- values - Vecteur numérique des graduations de l'axe des z.
- 'auto' - Active la sélection automatique des graduations de l'axe des z.
- 'manual' - Fige les graduations courantes de l'axe des z.
- 'mode' - Retourne le mode des graduations de l'axe des z.
- ax - Axes cibles. Par défaut, les axes courants.

## 📤 Argument de sortie

- ticks - Vecteur ligne numérique des graduations de l'axe des z.
- m - 'auto' ou 'manual'.

## 📄 Description


<b>zticks</b> obtient ou définit les graduations de l'axe des z des axes courants. 

Spécifier des graduations bascule le mode des graduations de l'axe des z sur <b>manual</b>.

## 💡 Exemple

Définir les graduations de l'axe des z.

```matlab

t = linspace(0, 10, 50);
plot3(sin(t), cos(t), t);
zticks(0:2:10);
ticks = zticks()

```


## 🔗 Voir aussi

[zticklabels](../../../graphics/3_labels_styling/1_axes_appearance/zticklabels.md), [ztickangle](../../../graphics/3_labels_styling/1_axes_appearance/ztickangle.md), [zlim](../../../graphics/3_labels_styling/1_axes_appearance/zlim.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
