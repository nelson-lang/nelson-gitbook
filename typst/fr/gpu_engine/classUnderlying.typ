#import "nelson_help.typ": *

= classUnderlying <gpu_engine:classUnderlying>

Classe des données d'un gpuArray.

== Syntaxe

- #raw("c = classUnderlying(G)");

== Argument d'entrée

/ G: un gpuArray.

== Argument de sortie

/ c: un vecteur de caractères.

== Description

#strong[c \= classUnderlying(G)]; renvoie la classe des valeurs stockées sur le périphérique, comme #strong[underlyingType(G)];.


== Exemple

``````matlab
classUnderlying(gpuArray(single(1)))
``````


== Voir aussi

#nlink(<gpu_engine:isaUnderlying>)[isaUnderlying];, #nlink(<types:underlyingType>)[underlyingType];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
