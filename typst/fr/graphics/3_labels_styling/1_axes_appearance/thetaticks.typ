#import "../../nelson_help.typ": *

= thetaticks <graphics:3_labels_styling.1_axes_appearance.thetaticks>

Définit ou retourne les graduations angulaires des axes polaires.

== Syntaxe

- #raw("ticks = thetaticks()");
- #raw("thetaticks(values)");
- #raw("thetaticks('auto')");
- #raw("thetaticks('manual')");
- #raw("m = thetaticks('mode')");
- #raw("thetaticks(ax, ...)");

== Argument d'entrée

/ values: Vecteur numérique de valeurs de graduation angulaire en degrés.
/ 'auto': Active la sélection automatique des graduations et étiquettes angulaires.
/ 'manual': Conserve les valeurs courantes de graduations angulaires.
/ 'mode': Retourne le mode des graduations angulaires.
/ ax: Axes polaire cible.

== Argument de sortie

/ ticks: Vecteur ligne numérique de valeurs de graduation angulaire en degrés.
/ m: 'auto' ou 'manual'.

== Description

#strong[thetaticks]; retourne ou définit les valeurs des graduations angulaires de l'axes polaire courant. Les valeurs sont exprimées en degrés.

 La définition de valeurs numériques passe le mode a #strong[manual];. Si les étiquettes angulaires sont en mode automatique, elles sont régénérées depuis les nouvelles valeurs.


== Exemple

Définir les graduations angulaires.

``````matlab

polarplot(linspace(0, 2*pi, 80), ones(1, 80));
thetaticks(0:45:360);
ticks = thetaticks()

``````


== Voir aussi

#nlink(<graphics:3_labels_styling.1_axes_appearance.thetaticklabels>)[thetaticklabels];, #nlink(<graphics:3_labels_styling.1_axes_appearance.thetalim>)[thetalim];, #nlink(<graphics:3_labels_styling.1_axes_appearance.rticks>)[rticks];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
