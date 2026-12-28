#import "nelson_help.typ": *

= bitset <operators:bitset>

Positionne un bit à une position donnée.

== Syntaxe

- #raw("r = bitset(A, pos)");
- #raw("r = bitset(A, pos, val)");
- #raw("r = bitset(A, pos, assumedtype)");
- #raw("r = bitset(A, pos, val, assumedtype)");

== Argument d'entrée

/ A: un tableau d'entiers, ou un tableau double de valeurs entières positives ou nulles.
/ pos: la position du bit (1 est le bit de poids faible).
/ val: la valeur du bit, #strong[0]; ou #strong[1]; (par défaut #strong[1];).
/ assumedtype: un nom de classe entière utilisé pour lire un double #strong[A]; (par défaut #strong['uint64'];).

== Argument de sortie

/ r: #strong[A]; avec le bit en position #strong[pos]; fixé à #strong[val];.

== Description

#strong[r \= bitset(A, pos)]; met à #strong[1]; le bit en position #strong[pos]; de #strong[A];.

 #strong[r \= bitset(A, pos, val)]; met ce bit à #strong[val];.

 Toutes les entrées non scalaires doivent avoir la même taille. Un #strong[val]; non nul met le bit à 1, zéro le met à 0.

 Lorsque #strong[A]; est un double, le résultat est double ; les entrées single ne sont pas acceptées.


== Exemple

``````matlab
bitset(uint8(0), 3)
``````


== Voir aussi

#nlink(<operators:bitget>)[bitget];, #nlink(<operators:bitand>)[bitand];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET
