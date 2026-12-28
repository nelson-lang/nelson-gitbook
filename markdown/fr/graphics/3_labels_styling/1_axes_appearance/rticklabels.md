# rticklabels

Définit ou retourne les étiquettes radiales des axes polaires.

## 📝 Syntaxe

- labels = rticklabels()
- rticklabels(labels)
- rticklabels('auto')
- rticklabels('manual')
- m = rticklabels('mode')
- rticklabels(ax, ...)

## 📥 Argument d'entrée

- labels - Tableau de cellules, tableau de chaînes, vecteur de caractères ou valeurs numériques converties en étiquettes.
- 'auto' - Génère les étiquettes radiales depuis les valeurs de graduation radiale.
- 'manual' - Conserve les étiquettes radiales courantes.
- 'mode' - Retourne le mode des étiquettes radiales.
- ax - Axes polaire cible.

## 📤 Argument de sortie

- labels - Tableau de cellules d'étiquettes radiales.
- m - 'auto' ou 'manual'.

## 📄 Description


<b>rticklabels</b> retourne ou définit les étiquettes affichées à cote des graduations radiales. 

La définition d'étiquettes passe le mode a <b>manual</b>. Le nombre d'étiquettes affichées est aligne sur le nombre de graduations radiales visibles.

## 💡 Exemple

Définir les étiquettes radiales.

```matlab

polarplot(linspace(0, 2*pi, 80), linspace(0, 3, 80));
rticks([0 1.5 3]);
rticklabels({'zero'; 'middle'; 'maximum'});
labels = rticklabels()

```


## 🔗 Voir aussi

[rticks](../../../graphics/3_labels_styling/1_axes_appearance/rticks.md), [thetaticklabels](../../../graphics/3_labels_styling/1_axes_appearance/thetaticklabels.md), [polarplot](../../../graphics/1_plots/2_polar_plots/polarplot.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
