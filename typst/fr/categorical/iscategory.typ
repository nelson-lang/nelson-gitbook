#import "nelson_help.typ": *

= iscategory <categorical:iscategory>

Déterminer si des noms sont des catégories.

== Syntaxe

- #raw("tf = iscategory(A, names)");

== Argument d'entrée

/ A: Tableau catégoriel d'entrée.
/ names: Nom de catégorie, tableau de strings, tableau de cellules de chaînes de caractères ou pattern à tester.

== Argument de sortie

/ tf: Résultat logique de même taille que #strong[names];, sauf pour un pattern ou le résultat est scalaire.

== Description

#strong[iscategory]; teste si les noms demandes sont présents dans la liste des catégories de #strong[A];.

 Les éléments non définis ne créent pas de catégorie.


== Exemple

Tester plusieurs noms de catégories.

``````matlab
A = categorical({'red','blue'}); tf = iscategory(A, {'red','green'})
``````


== Voir aussi

#nlink(<categorical:categories>)[categories];, #nlink(<categorical:addcats>)[addcats];, #nlink(<categorical:removecats>)[removecats];, #nlink(<categorical:isundefined>)[isundefined];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
