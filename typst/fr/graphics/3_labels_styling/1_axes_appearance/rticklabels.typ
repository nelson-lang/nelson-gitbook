#import "../../nelson_help.typ": *

= rticklabels <graphics:3_labels_styling.1_axes_appearance.rticklabels>

Définit ou retourne les étiquettes radiales des axes polaires.

== Syntaxe

- #raw("labels = rticklabels()");
- #raw("rticklabels(labels)");
- #raw("rticklabels('auto')");
- #raw("rticklabels('manual')");
- #raw("m = rticklabels('mode')");
- #raw("rticklabels(ax, ...)");

== Argument d'entrée

/ labels: Tableau de cellules, tableau de chaînes, vecteur de caractères ou valeurs numériques converties en étiquettes.
/ 'auto': Génère les étiquettes radiales depuis les valeurs de graduation radiale.
/ 'manual': Conserve les étiquettes radiales courantes.
/ 'mode': Retourne le mode des étiquettes radiales.
/ ax: Axes polaire cible.

== Argument de sortie

/ labels: Tableau de cellules d'étiquettes radiales.
/ m: 'auto' ou 'manual'.

== Description

#strong[rticklabels]; retourne ou définit les étiquettes affichées à cote des graduations radiales.

 La définition d'étiquettes passe le mode a #strong[manual];. Le nombre d'étiquettes affichées est aligne sur le nombre de graduations radiales visibles.


== Exemple

Définir les étiquettes radiales.

``````matlab

polarplot(linspace(0, 2*pi, 80), linspace(0, 3, 80));
rticks([0 1.5 3]);
rticklabels({'zero'; 'middle'; 'maximum'});
labels = rticklabels()

``````


== Voir aussi

#nlink(<graphics:3_labels_styling.1_axes_appearance.rticks>)[rticks];, #nlink(<graphics:3_labels_styling.1_axes_appearance.thetaticklabels>)[thetaticklabels];, #nlink(<graphics:1_plots.2_polar_plots.polarplot>)[polarplot];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
