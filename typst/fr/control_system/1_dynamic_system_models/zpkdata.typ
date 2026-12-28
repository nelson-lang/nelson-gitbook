#import "../nelson_help.typ": *

= zpkdata <control_system:1_dynamic_system_models.zpkdata>

Accède aux données d'un modèle zéros-pôles-gain.

== Syntaxe

- #raw("[z, p, k] = zpkdata(sys)");
- #raw("[z, p, k, Ts] = zpkdata(sys)");
- #raw("[z, p, k] = zpkdata(sys, 'v')");

== Argument d'entrée

/ sys: un modèle LTI.
/ 'v': renvoie les zéros et les pôles en vecteurs colonne pour un modèle à une entrée et une sortie.

== Argument de sortie

/ z: zéros : tableau de cellules de vecteurs colonne, un par voie.
/ p: pôles : tableau de cellules de vecteurs colonne, un par voie.
/ k: gains : matrice avec une valeur par voie.
/ Ts: période d'échantillonnage.

== Description

#strong[zpkdata(sys)]; renvoie les zéros, les pôles et les gains du modèle #strong[sys];. Un modèle #strong[tf]; ou #strong[ss]; est d'abord converti en modèle zéros-pôles-gain.

 Les résultats ont une ligne par sortie du modèle et une colonne par entrée.


== Exemple

``````matlab
sys = zpk(-1, [-2 -3], 5);
[z, p, k] = zpkdata(sys)
[z, p, k] = zpkdata(sys, 'v')
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.zpk>)[zpk];, #nlink(<control_system:1_dynamic_system_models.tfdata>)[tfdata];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
