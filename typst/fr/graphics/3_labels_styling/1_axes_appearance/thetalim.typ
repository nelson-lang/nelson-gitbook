#import "../../nelson_help.typ": *

= thetalim <graphics:3_labels_styling.1_axes_appearance.thetalim>

Définit ou retourne les limites angulaires des axes polaires.

== Syntaxe

- #raw("lims = thetalim()");
- #raw("thetalim([thetamin, thetamax])");
- #raw("thetalim('auto')");
- #raw("thetalim('manual')");
- #raw("m = thetalim('mode')");
- #raw("thetalim(ax, ...)");

== Argument d'entrée

/ \[thetamin, thetamax\]: Vecteur à deux éléments de limites angulaires en degrés. La seconde valeur doit être supérieure à la première.
/ 'auto': Utilise les limites angulaires automatiques, actuellement \[0 360\].
/ 'manual': Conserve les limites angulaires courantes.
/ 'mode': Retourne le mode des limites angulaires.
/ ax: Axes polaire cible.

== Argument de sortie

/ lims: Vecteur à deux éléments de limites angulaires en degrés.
/ m: 'auto' ou 'manual'.

== Description

#strong[thetalim]; retourne ou définit les limites angulaires de l'axes polaire courant. Contrairement aux angles de données de #strong[polarplot];, les limites angulaires sont exprimées en degrés.

 La définition de limites numériques passe le mode des limites angulaires a #strong[manual];.


== Exemple

Afficher seulement la moitié supérieure d'un trace polaire.

``````matlab

theta = linspace(0, pi, 100);
polarplot(theta, sin(theta));
thetalim([0 180]);
lims = thetalim()

``````


== Voir aussi

#nlink(<graphics:3_labels_styling.1_axes_appearance.thetaticks>)[thetaticks];, #nlink(<graphics:3_labels_styling.1_axes_appearance.thetaticklabels>)[thetaticklabels];, #nlink(<graphics:3_labels_styling.1_axes_appearance.rlim>)[rlim];, #nlink(<graphics:1_plots.2_polar_plots.polarplot>)[polarplot];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
