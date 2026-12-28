#import "../../nelson_help.typ": *

= rlim <graphics:3_labels_styling.1_axes_appearance.rlim>

Définit ou retourne les limites radiales des axes polaires.

== Syntaxe

- #raw("lims = rlim()");
- #raw("rlim([rmin, rmax])");
- #raw("rlim('auto')");
- #raw("rlim('manual')");
- #raw("m = rlim('mode')");
- #raw("rlim(ax, ...)");

== Argument d'entrée

/ \[rmin, rmax\]: Vecteur à deux éléments. La seconde valeur doit être supérieure à la première.
/ 'auto': Active la sélection automatique des limites radiales à partir des données tracées.
/ 'manual': Conserve les limites radiales courantes jusqu'a modification explicite.
/ 'mode': Retourne le mode courant des limites radiales.
/ ax: Axes polaire cible.

== Argument de sortie

/ lims: Vecteur à deux éléments : \[rmin, rmax\].
/ m: 'auto' ou 'manual'.

== Description

#strong[rlim]; retourne ou définit les limites radiales de l'axes polaire courant.

 La définition de limites numériques passe le mode radial a #strong[manual];. Le mode #strong[auto]; recalcule les limites lors du rafraîchissement de l'axes polaire.


== Exemple

Définir les limites radiales.

``````matlab

theta = linspace(0, 2*pi, 100);
polarplot(theta, 2 + sin(theta));
rlim([0 3]);
currentLimits = rlim()
currentMode = rlim('mode')

``````


== Voir aussi

#nlink(<graphics:1_plots.2_polar_plots.polarplot>)[polarplot];, #nlink(<graphics:1_plots.2_polar_plots.polaraxes>)[polaraxes];, #nlink(<graphics:3_labels_styling.1_axes_appearance.rticks>)[rticks];, #nlink(<graphics:3_labels_styling.1_axes_appearance.thetalim>)[thetalim];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
