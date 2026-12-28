#import "../nelson_help.typ": *

= order <control_system:1_dynamic_system_models.order>

Nombre d'états d'un modèle.

== Syntaxe

- #raw("n = order(sys)");

== Argument d'entrée

/ sys: un modèle LTI.

== Argument de sortie

/ n: nombre d'états.

== Description

#strong[order(sys)]; renvoie le nombre d'états du modèle #strong[sys];. Pour un modèle #strong[tf]; ou #strong[zpk];, c'est le nombre d'états après conversion avec #strong[ss];.

 Les retards ne sont pas comptés.


== Exemple

``````matlab
sys = tf(1, [1 2 3]);
n = order(sys)
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.ss>)[ss];, #nlink(<control_system:1_dynamic_system_models.minreal>)[minreal];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
