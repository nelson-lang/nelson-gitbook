#import "nelson_help.typ": *

= bitxor <operators:bitxor>

Opération XOR bit à bit

== Syntaxe

- #raw("C = bitxor(A, B)");
- #raw("C = bitxor(A, B, assumedtype)");

== Argument d'entrée

/ A: variable : double, logical, integer
/ B: variable : double, logical, integer
/ assumedtype: 'int64', 'int32', 'int16', 'int8', 'uint64', 'uint32', 'uint16' ou 'uint8'.

== Argument de sortie

/ C: Résultat de l'opération XOR bit à bit

== Description

#strong[C \= bitxor(A, B)]; returns the bit-wise XOR of #strong[A]; and #strong[B];.

 Les entrées entières doivent être de la même classe, ou combinées avec un double scalaire contenant une valeur de cette classe. Les entrées double et logiques doivent contenir des valeurs entières positives ou nulles inférieures à 2^64, ou des valeurs de #strong[assumedtype]; lorsqu'il est fourni ; le résultat est alors double. Deux entrées logiques donnent un résultat logique. Les entrées single ne sont pas acceptées.


== Exemple

``````matlab
A = uint16([0 1; 0 1]);
B = uint16([0 0; 1 1]);
R = bitxor(A, B)

``````


== Voir aussi

#nlink(<operators:bitand>)[bitand];, #nlink(<operators:bitor>)[bitor];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET
