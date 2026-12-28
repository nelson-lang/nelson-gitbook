#import "../../nelson_help.typ": *

= ytickformat <graphics:3_labels_styling.1_axes_appearance.ytickformat>

Définir ou obtenir le format des étiquettes de l'axe des y.

== Syntaxe

- #raw("ytickformat(fmt)");
- #raw("fmt = ytickformat()");
- #raw("ytickformat(ax, ...)");

== Argument d'entrée

/ fmt: Spécificateur de format : une conversion de type sprintf ou un mot-clé prédéfini.
/ ax: Axes cibles. Par défaut, les axes courants.

== Argument de sortie

/ fmt: Format courant des étiquettes.

== Description

#strong[ytickformat]; définit ou obtient le format des étiquettes de l'axe des y des axes courants.

 Le format s'applique aux étiquettes générées automatiquement.

 Le format est une conversion de type sprintf (par exemple #strong[%.2f]; ou #strong[%g];) appliquée à chaque valeur numérique de graduation. Les mots-clés prédéfinis #strong[usd];, #strong[eur];, #strong[gbp];, #strong[jpy];, #strong[degrees]; et #strong[percentage]; sont également acceptés. Les étiquettes personnalisées définies avec yticklabels ont priorité sur le format.


== Exemple

Formater les étiquettes de l'axe des y.

``````matlab

plot(1:10, (1:10) * 100);
ytickformat('usd');

``````


== Voir aussi

#nlink(<graphics:3_labels_styling.1_axes_appearance.yticks>)[yticks];, #nlink(<graphics:3_labels_styling.1_axes_appearance.yticklabels>)[yticklabels];, #nlink(<graphics:3_labels_styling.1_axes_appearance.xtickformat>)[xtickformat];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET
