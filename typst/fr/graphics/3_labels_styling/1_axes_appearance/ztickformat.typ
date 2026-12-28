#import "../../nelson_help.typ": *

= ztickformat <graphics:3_labels_styling.1_axes_appearance.ztickformat>

Définir ou obtenir le format des étiquettes de l'axe des z.

== Syntaxe

- #raw("ztickformat(fmt)");
- #raw("fmt = ztickformat()");
- #raw("ztickformat(ax, ...)");

== Argument d'entrée

/ fmt: Spécificateur de format : une conversion de type sprintf ou un mot-clé prédéfini.
/ ax: Axes cibles. Par défaut, les axes courants.

== Argument de sortie

/ fmt: Format courant des étiquettes.

== Description

#strong[ztickformat]; définit ou obtient le format des étiquettes de l'axe des z des axes courants.

 Le format s'applique aux étiquettes générées automatiquement.

 Le format est une conversion de type sprintf (par exemple #strong[%.2f]; ou #strong[%g];) appliquée à chaque valeur numérique de graduation. Les mots-clés prédéfinis #strong[usd];, #strong[eur];, #strong[gbp];, #strong[jpy];, #strong[degrees]; et #strong[percentage]; sont également acceptés. Les étiquettes personnalisées définies avec zticklabels ont priorité sur le format.


== Exemple

Formater les étiquettes de l'axe des z.

``````matlab

t = linspace(0, 10, 50);
plot3(sin(t), cos(t), t / 4);
ztickformat('%.1f');

``````


== Voir aussi

#nlink(<graphics:3_labels_styling.1_axes_appearance.zticks>)[zticks];, #nlink(<graphics:3_labels_styling.1_axes_appearance.zticklabels>)[zticklabels];, #nlink(<graphics:3_labels_styling.1_axes_appearance.xtickformat>)[xtickformat];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET
