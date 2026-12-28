#import "nelson_help.typ": *

= categories <categorical:categories>

Lister les catégories d'un tableau catégoriel.

== Syntaxe

- #raw("names = categories(A)");
- #raw("names = categories(A, 'OutputType', type)");

== Argument d'entrée

/ A: Tableau catégoriel d'entrée.
/ type: Représentation de sortie: #strong['char'];, #strong['string']; ou #strong['categorical'];.

== Argument de sortie

/ names: Noms de catégories dans l'ordre des catégories.

== Description

#strong[categories]; retourne la liste des catégories associée à un tableau catégoriel.

 Les éléments non définis ne sont pas des catégories. La sortie par défaut est un tableau de cellules de chaînes de caractères.


== Exemples

Retourner les noms de catégories.

``````matlab
A = categorical({'red','blue','red'}); names = categories(A)
``````

Retourner les noms sous forme de strings.

``````matlab
A = categorical({'small','large'}); names = categories(A, 'OutputType', 'string')
``````


== Voir aussi

#nlink(<categorical:categorical>)[categorical];, #nlink(<categorical:addcats>)[addcats];, #nlink(<categorical:renamecats>)[renamecats];, #nlink(<categorical:reordercats>)[reordercats];, #nlink(<categorical:iscategory>)[iscategory];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
