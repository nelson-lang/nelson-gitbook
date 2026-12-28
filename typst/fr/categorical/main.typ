#import "nelson_help.typ": *

= Tableaux catégoriels

Le module Categorical fournit des tableaux dont les éléments appartiennent à un ensemble fixe de catégories textuelles.

== Functions

- #nlink(<categorical:addcats>)[addcats]: Ajouter des catégories a un tableau catégoriel.
- #nlink(<categorical:categorical>)[categorical]: Créer un tableau catégoriel.
- #nlink(<categorical:categories>)[categories]: Lister les catégories d'un tableau catégoriel.
- #nlink(<categorical:combinations>)[combinations]: Générer toutes les combinaisons de valeurs.
- #nlink(<categorical:countcats>)[countcats]: Compter les éléments catégoriels par catégorie.
- #nlink(<categorical:histcounts>)[histcounts]: Compter les valeurs catégorielles pour des resumes de type histogramme.
- #nlink(<categorical:iscategorical>)[iscategorical]: Déterminer si un tableau est catégoriel.
- #nlink(<categorical:iscategory>)[iscategory]: Déterminer si des noms sont des catégories.
- #nlink(<categorical:isordinal>)[isordinal]: Déterminer si un tableau catégoriel est ordinal.
- #nlink(<categorical:isprotected>)[isprotected]: Déterminer si un tableau catégoriel est protégé.
- #nlink(<categorical:isundefined>)[isundefined]: Trouver les éléments catégoriels non définis.
- #nlink(<categorical:mergecats>)[mergecats]: Fusionner des catégories dans un tableau catégoriel.
- #nlink(<categorical:removecats>)[removecats]: Supprimer des catégories d'un tableau catégoriel.
- #nlink(<categorical:renamecats>)[renamecats]: Renommer les catégories d'un tableau catégoriel.
- #nlink(<categorical:reordercats>)[reordercats]: Reordonner les catégories d'un tableau catégoriel.
- #nlink(<categorical:setcats>)[setcats]: Définir la liste des catégories d'un tableau catégoriel.


#nested[
#pagebreak(weak: true)
#include "addcats.typ"
#pagebreak(weak: true)
#include "categorical.typ"
#pagebreak(weak: true)
#include "categories.typ"
#pagebreak(weak: true)
#include "combinations.typ"
#pagebreak(weak: true)
#include "countcats.typ"
#pagebreak(weak: true)
#include "histcounts.typ"
#pagebreak(weak: true)
#include "iscategorical.typ"
#pagebreak(weak: true)
#include "iscategory.typ"
#pagebreak(weak: true)
#include "isordinal.typ"
#pagebreak(weak: true)
#include "isprotected.typ"
#pagebreak(weak: true)
#include "isundefined.typ"
#pagebreak(weak: true)
#include "mergecats.typ"
#pagebreak(weak: true)
#include "removecats.typ"
#pagebreak(weak: true)
#include "renamecats.typ"
#pagebreak(weak: true)
#include "reordercats.typ"
#pagebreak(weak: true)
#include "setcats.typ"
]
