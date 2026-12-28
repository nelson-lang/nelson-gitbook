#import "nelson_help.typ": *

= existsOnGPU <gpu_engine:existsOnGPU>

Vérifie qu'une valeur est un gpuArray présent sur le périphérique.

== Syntaxe

- #raw("tf = existsOnGPU(x)");

== Argument d'entrée

/ x: une valeur quelconque.

== Argument de sortie

/ tf: vrai quand x est un gpuArray dont les données sont encore sur le périphérique.

== Description

#strong[existsOnGPU(x)]; renvoie #strong[true]; pour un #strong[gpuArray]; valide et #strong[false]; pour toute autre valeur, y compris un gpuArray dont le handle n'est plus valide.


== Exemple

``````matlab
if canUseGPU()
  g = gpuArray(single(1:3));
  existsOnGPU(g)
  existsOnGPU(1:3)
end
``````


== Voir aussi

#nlink(<gpu_engine:isgpuarray>)[isgpuarray];, #nlink(<gpu_engine:gpuArray>)[gpuArray];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
