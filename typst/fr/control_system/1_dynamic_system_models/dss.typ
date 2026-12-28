#import "../nelson_help.typ": *

= dss <control_system:1_dynamic_system_models.dss>

Modèle d'état descripteur.

== Syntaxe

- #raw("sys = dss(A, B, C, D, E)");
- #raw("sys = dss(A, B, C, D, E, Ts)");
- #raw("sys = dss(..., name, value)");

== Argument d'entrée

/ A, B, C, D: matrices du modèle.
/ E: matrice de même taille que A. Elle peut être singulière.
/ Ts: période d'échantillonnage.
/ name, value: propriétés du modèle.

== Argument de sortie

/ sys: un modèle #strong[ss];.

== Description

#strong[dss]; crée le modèle #strong[E dx\/dt \= A x + B u];, #strong[y \= C x + D u];. En temps discret, #strong[dx\/dt]; est l'état suivant.


== Exemple

``````matlab
sys = dss(-1, 2, 3, 0, 5)
pole(sys)
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.ss>)[ss];, #nlink(<control_system:1_dynamic_system_models.isproper>)[isproper];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
