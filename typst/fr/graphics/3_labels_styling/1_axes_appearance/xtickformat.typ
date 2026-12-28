#import "../../nelson_help.typ": *

= xtickformat <graphics:3_labels_styling.1_axes_appearance.xtickformat>

Définir ou obtenir le format des étiquettes de l'axe des x.

== Syntaxe

- #raw("xtickformat(fmt)");
- #raw("fmt = xtickformat()");
- #raw("xtickformat(ax, ...)");

== Argument d'entrée

/ fmt: Spécificateur de format : une conversion de type sprintf ou un mot-clé prédéfini.
/ ax: Axes cibles. Par défaut, les axes courants.

== Argument de sortie

/ fmt: Format courant des étiquettes.

== Description

#strong[xtickformat]; définit ou obtient le format des étiquettes de l'axe des x des axes courants.

 Le format s'applique aux étiquettes générées automatiquement.

 Le format est une conversion de type sprintf (par exemple #strong[%.2f]; ou #strong[%g];) appliquée à chaque valeur numérique de graduation. Les mots-clés prédéfinis #strong[usd];, #strong[eur];, #strong[gbp];, #strong[jpy];, #strong[degrees]; et #strong[percentage]; sont également acceptés. Les étiquettes personnalisées définies avec xticklabels ont priorité sur le format.


== Exemple

Formater les étiquettes de l'axe des x.

``````matlab

plot(1:10, (1:10) / 4);
xtickformat('%.2f');

``````


== Voir aussi

#nlink(<graphics:3_labels_styling.1_axes_appearance.xticks>)[xticks];, #nlink(<graphics:3_labels_styling.1_axes_appearance.xticklabels>)[xticklabels];, #nlink(<graphics:3_labels_styling.1_axes_appearance.ytickformat>)[ytickformat];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET
