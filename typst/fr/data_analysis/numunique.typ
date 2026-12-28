#import "nelson_help.typ": *

= numunique <data_analysis:numunique>

Nombre de valeurs distinctes.

== Syntaxe

- #raw("n = numunique(A)");
- #raw("n = numunique(A, 'rows')");

== Argument d'entrée

/ A: un tableau, un tableau de cellules de vecteurs de caractères ou un tableau de chaînes.
/ 'rows': compte les lignes distinctes au lieu des éléments distincts.

== Argument de sortie

/ n: un scalaire double : le nombre de valeurs (ou de lignes) distinctes.

== Description

#strong[n \= numunique(A)]; renvoie le nombre d'éléments distincts de #strong[A];. Chaque valeur #strong[NaN]; compte comme distincte.

 #strong[n \= numunique(A, 'rows')]; renvoie le nombre de lignes distinctes de #strong[A];.


== Exemple

``````matlab
numunique([1 2 2 NaN NaN])
numunique([1 2; 1 2], 'rows')
``````


== Voir aussi

#nlink(<data_analysis:allunique>)[allunique];, #nlink(<data_analysis:unique>)[unique];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
