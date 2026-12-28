#import "nelson_help.typ": *

= isUnderlyingType <types:isUnderlyingType>

Teste le type de données sous-jacent.

== Syntaxe

- #raw("tf = isUnderlyingType(X, typename)");

== Argument d'entrée

/ X: une valeur quelconque.
/ typename: un nom de classe, ou une catégorie : #strong['numeric'];, #strong['float']; ou #strong['integer'];.

== Argument de sortie

/ tf: un scalaire logique.

== Description

#strong[tf \= isUnderlyingType(X, typename)]; renvoie #strong[true]; si #strong[underlyingType(X)]; vaut #strong[typename];, ou appartient à la catégorie donnée. Pour un gpuArray, c'est le type des données sur le périphérique qui est utilisé.


== Exemple

``````matlab
isUnderlyingType(single(1), 'float')
isUnderlyingType(int8(1), 'single')
``````


== Voir aussi

#nlink(<types:underlyingType>)[underlyingType];, #nlink(<types:isa>)[isa];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
