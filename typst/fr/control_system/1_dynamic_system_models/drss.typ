#import "../nelson_help.typ": *

= drss <control_system:1_dynamic_system_models.drss>

Modèle d'état stable aléatoire à temps discret.

== Syntaxe

- #raw("sys = drss(n)");
- #raw("sys = drss(n, p, m)");
- #raw("sys = drss(n, p, m, s1, s2, ...)");

== Argument d'entrée

/ n: nombre d'états, aléatoire par défaut.
/ p: nombre de sorties, 1 par défaut.
/ m: nombre d'entrées, 1 par défaut.
/ s1, s2: tailles d'un tableau de modèles.

== Argument de sortie

/ sys: modèle ss, ou tableau de modèles ss.

== Description

#strong[drss]; crée un modèle stable avec des valeurs aléatoires. Certains éléments de #strong[B];, #strong[C]; et #strong[D]; sont nuls. La période d'échantillonnage n'est pas précisée (-1).

 Utilisez #strong[rng]; pour obtenir de nouveau le même modèle.


== Exemple

``````matlab
sys = drss(3, 2, 1)
isstable(sys)
``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.rss>)[rss];, #nlink(<control_system:1_dynamic_system_models.ss>)[ss];, #nlink(<signal_processing:4_digital_filters.isstable>)[isstable];, #nlink(<control_system:1_dynamic_system_models.stack>)[stack];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
