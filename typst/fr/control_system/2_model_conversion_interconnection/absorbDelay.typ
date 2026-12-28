#import "../nelson_help.typ": *

= absorbDelay <control_system:2_model_conversion_interconnection.absorbDelay>

Remplace les retards.

== Syntaxe

- #raw("sysnd = absorbDelay(sysd)");
- #raw("[sysnd, G] = absorbDelay(sysd)");

== Argument d'entrée

/ sysd: modèle avec retards.

== Argument de sortie

/ sysnd: modèle équivalent.
/ G: matrice qui donne les états initiaux de #strong[sysnd]; à partir de ceux de #strong[sysd];, pour un modèle #strong[ss];.

== Description

En temps discret, les retards deviennent des pôles en #strong[z \= 0];. En temps continu, les retards d'un modèle #strong[ss]; deviennent des retards internes.


== Exemple

``````matlab
sys = tf(1, [1 0.5], 0.1, 'InputDelay', 2);
absorbDelay(sys)
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.hasdelay>)[hasdelay];, #nlink(<control_system:1_dynamic_system_models.totaldelay>)[totaldelay];, #nlink(<control_system:2_model_conversion_interconnection.pade>)[pade];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
