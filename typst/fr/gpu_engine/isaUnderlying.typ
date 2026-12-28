#import "nelson_help.typ": *

= isaUnderlying <gpu_engine:isaUnderlying>

Teste la classe des données d'un gpuArray.

== Syntaxe

- #raw("tf = isaUnderlying(G, typename)");

== Argument d'entrée

/ G: un gpuArray.
/ typename: un nom de classe, ou #strong['numeric'];, #strong['float']; ou #strong['integer'];.

== Argument de sortie

/ tf: un scalaire logique.

== Description

#strong[tf \= isaUnderlying(G, typename)]; renvoie #strong[true]; si les valeurs stockées sur le périphérique sont de classe #strong[typename]; ou de la catégorie donnée, comme #strong[isUnderlyingType(G, typename)];.


== Exemple

``````matlab
isaUnderlying(gpuArray(single(1)), 'float')
``````


== Voir aussi

#nlink(<gpu_engine:classUnderlying>)[classUnderlying];, #nlink(<types:isUnderlyingType>)[isUnderlyingType];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
