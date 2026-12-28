#import "nelson_help.typ": *

= gputimeit <gpu_engine:gputimeit>

Chronomètre une fonction exécutée sur le GPU.

== Syntaxe

- #raw("t = gputimeit(f)");
- #raw("t = gputimeit(f, n)");

== Argument d'entrée

/ f: un handle de fonction sans argument d'entrée.
/ n: nombre de sorties demandées à f (par défaut : 1, ou 0 quand f ne renvoie rien).

== Argument de sortie

/ t: le temps typique, en secondes, d'une exécution de f menée à son terme.

== Description

#strong[gputimeit(f)]; appelle f plusieurs fois, attend la fin du périphérique après chaque série d'appels et renvoie le temps médian d'un appel. Le premier appel, qui compile les noyaux GPU, n'est pas chronométré.

 Contrairement à #strong[tic]; et #strong[toc]; seuls, le résultat inclut le temps d'exécution du périphérique, pas seulement celui de la mise en file du calcul.


== Exemple

``````matlab
if canUseGPU()
  a = gpuArray(rand(1000, 'single'));
  t = gputimeit(@() a * a)
end
``````


== Voir aussi

#nlink(<gpu_engine:gpuDevice>)[gpuDevice];, #nlink(<time:7_timers.timeit>)[timeit];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET
