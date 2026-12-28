#import "nelson_help.typ": *

= allunique <data_analysis:allunique>

Teste si toutes les valeurs sont distinctes.

== Syntaxe

- #raw("tf = allunique(A)");
- #raw("tf = allunique(A, 'rows')");

== Argument d'entrée

/ A: un tableau, un tableau de cellules de vecteurs de caractères ou un tableau de chaînes.
/ 'rows': compare les lignes au lieu des éléments.

== Argument de sortie

/ tf: un scalaire logique : #strong[true]; si aucune valeur (ou ligne) n'apparaît deux fois.

== Description

#strong[tf \= allunique(A)]; renvoie #strong[true]; si tous les éléments de #strong[A]; sont distincts. Les valeurs #strong[NaN]; sont toutes distinctes et un tableau vide donné #strong[true];.

 #strong[tf \= allunique(A, 'rows')]; compare les lignes de #strong[A];.


== Exemple

``````matlab
allunique([1 2 3])
allunique([1 2 2])
``````


== Voir aussi

#nlink(<data_analysis:numunique>)[numunique];, #nlink(<data_analysis:unique>)[unique];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
