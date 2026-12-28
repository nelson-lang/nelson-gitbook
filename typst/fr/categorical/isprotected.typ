#import "nelson_help.typ": *

= isprotected <categorical:isprotected>

Déterminer si un tableau catégoriel est protégé.

== Syntaxe

- #raw("tf = isprotected(A)");

== Argument d'entrée

/ A: Valeur d'entrée.

== Argument de sortie

/ tf: Scalaire logique qui vaut #strong[true]; pour les tableaux catégoriels protégés.

== Description

#strong[isprotected]; indique si un tableau catégoriel empêche l'ajout implicite de catégories pendant une affectation.

 Les tableaux catégoriels ordinaux sont automatiquement protégés.


== Exemple

Créer puis tester un tableau protège.

``````matlab
A = categorical({'low','high'}, {'low','high'}, 'Protected', true); tf = isprotected(A)
``````


== Voir aussi

#nlink(<categorical:categorical>)[categorical];, #nlink(<categorical:isordinal>)[isordinal];, #nlink(<categorical:addcats>)[addcats];, #nlink(<categorical:setcats>)[setcats];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
