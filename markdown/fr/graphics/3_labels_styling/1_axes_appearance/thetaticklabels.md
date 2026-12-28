# thetaticklabels

Définit ou retourne les étiquettes angulaires des axes polaires.

## 📝 Syntaxe

- labels = thetaticklabels()
- thetaticklabels(labels)
- thetaticklabels('auto')
- thetaticklabels('manual')
- m = thetaticklabels('mode')
- thetaticklabels(ax, ...)

## 📥 Argument d'entrée

- labels - Tableau de cellules, tableau de chaînes, vecteur de caractères ou valeurs numériques converties en étiquettes.
- 'auto' - Génère les étiquettes angulaires depuis les valeurs de graduation angulaire.
- 'manual' - Conserve les étiquettes angulaires courantes.
- 'mode' - Retourne le mode des étiquettes angulaires.
- ax - Axes polaire cible.

## 📤 Argument de sortie

- labels - Tableau de cellules d'étiquettes angulaires.
- m - 'auto' ou 'manual'.

## 📄 Description


<b>thetaticklabels</b> retourne ou définit les étiquettes affichées à cote des graduations angulaires. 

La définition d'étiquettes passe le mode a <b>manual</b>. Le nombre d'étiquettes affichées est aligne sur le nombre de graduations angulaires visibles.

## 💡 Exemple

Définir des étiquettes angulaires personnalisées.

```matlab

polarplot(linspace(0, 2*pi, 80), ones(1, 80));
thetaticks(0:90:360);
thetaticklabels({'E'; 'N'; 'W'; 'S'; 'E'});
labels = thetaticklabels()

```


## 🔗 Voir aussi

[thetaticks](../../../graphics/3_labels_styling/1_axes_appearance/thetaticks.md), [rticklabels](../../../graphics/3_labels_styling/1_axes_appearance/rticklabels.md), [polarplot](../../../graphics/1_plots/2_polar_plots/polarplot.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
