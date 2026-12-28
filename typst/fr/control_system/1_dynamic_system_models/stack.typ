#import "../nelson_help.typ": *

= stack <control_system:1_dynamic_system_models.stack>

Tableau de modèles.

== Syntaxe

- #raw("sysa = stack(dim, sys1, sys2, ...)");

== Argument d'entrée

/ dim: dimension du tableau selon laquelle les modèles sont placés.
/ sys1, sys2, ...: modèles ayant le même nombre d'entrées et de sorties et la même période d'échantillonnage.

== Argument de sortie

/ sysa: tableau de modèles.

== Description

#strong[stack]; place des modèles dans un tableau. #strong[sysa(:, :, k)]; sélectionne le modèle #strong[k];, et #strong[sysa(:, :, k) \= sys]; le remplace.

 Les opérations comme #strong[+];, #strong[\*];, #strong[feedback]; ou #strong[c2d];, et les fonctions comme #strong[pole]; ou #strong[dcgain];, sont appliquées à chaque modèle. Les résultats sont placés après la deuxième dimension.

 #strong[reshape]; et #strong[permute]; changent les dimensions du tableau. #strong[sysa.SamplingGrid]; contient les valeurs de paramètres de chaque modèle dans une structure.

 Les fonctions de tracé comme #strong[bode]; ouvrent une figure par modèle. Avec des arguments de sortie, elles demandent un seul modèle.


== Exemple

``````matlab
sysa = stack(1, tf(1, [1 1]), tf(1, [1 2]), tf(1, [1 3]));
size(sysa)
dcgain(sysa)
sysa(:, :, 2)
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.repsys>)[repsys];, #nlink(<control_system:1_dynamic_system_models.nmodels>)[nmodels];, #nlink(<control_system:1_dynamic_system_models.tf>)[tf];, #nlink(<control_system:1_dynamic_system_models.ss>)[ss];, #nlink(<control_system:1_dynamic_system_models.zpk>)[zpk];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
