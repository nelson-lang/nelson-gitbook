#import "../../nelson_help.typ": *

= xticks <graphics:3_labels_styling.1_axes_appearance.xticks>

Définir ou obtenir les graduations de l'axe des x.

== Syntaxe

- #raw("ticks = xticks()");
- #raw("xticks(values)");
- #raw("xticks('auto')");
- #raw("xticks('manual')");
- #raw("m = xticks('mode')");
- #raw("xticks(ax, ...)");

== Argument d'entrée

/ values: Vecteur numérique des graduations de l'axe des x.
/ 'auto': Active la sélection automatique des graduations de l'axe des x.
/ 'manual': Fige les graduations courantes de l'axe des x.
/ 'mode': Retourne le mode des graduations de l'axe des x.
/ ax: Axes cibles. Par défaut, les axes courants.

== Argument de sortie

/ ticks: Vecteur ligne numérique des graduations de l'axe des x.
/ m: 'auto' ou 'manual'.

== Description

#strong[xticks]; obtient ou définit les graduations de l'axe des x des axes courants.

 Spécifier des graduations bascule le mode des graduations de l'axe des x sur #strong[manual];.


== Exemple

Définir les graduations de l'axe des x.

``````matlab

x = linspace(0, 10, 50);
plot(x, sin(x));
xticks(0:2:10);
ticks = xticks()

``````


== Voir aussi

#nlink(<graphics:3_labels_styling.1_axes_appearance.xticklabels>)[xticklabels];, #nlink(<graphics:3_labels_styling.1_axes_appearance.xtickangle>)[xtickangle];, #nlink(<graphics:3_labels_styling.1_axes_appearance.xlim>)[xlim];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET
