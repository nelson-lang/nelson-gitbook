# bubblelim

Définit ou retourne les limites des données de taille des bulles.

## 📝 Syntaxe

- bubblelim(limits)
- bubblelim('auto')
- bubblelim('manual')
- bubblelim(ax, ...)
- limits = bubblelim()
- mode = bubblelim('mode')

## 📥 Argument d'entrée

- limits - Vecteur numérique à deux éléments [min max].
- ax - Axes cible. Si omis, les axes courants sont utilisés.

## 📤 Argument de sortie

- limits - Limites courantes des données de taille des bulles.

## 📄 Description


<b>bubblelim</b> contrôle les limites de données utilisées pour convertir <b>SizeData</b> en diamètres de bulles.

## 💡 Exemple

Définir les limites de bulles.

```matlab
figure();
bubblechart(1:3, [2 4 6], [10 100 1000]);
bubblelim([10 1000]);
```
<img src="bubblelim_1.svg" align="middle"/>


## 🔗 Voir aussi

[bubblechart](../../../graphics/1_plots/4_data_distribution_plots/bubblechart.md), [bubblesize](../../../graphics/1_plots/4_data_distribution_plots/bubblesize.md).
<!--
## 👤 Auteur

Allan CORNET
-->
