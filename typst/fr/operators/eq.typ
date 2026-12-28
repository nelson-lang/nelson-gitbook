#import "nelson_help.typ": *

= eq <operators:eq>

égalité, opérateur \=\=

== Syntaxe

- #raw("C = eq(A, B)");
- #raw("C = (A == B)");

== Argument d'entrée

/ A: une variable
/ B: une variable

== Argument de sortie

/ C: résultat de A \=\= B

== Description

#strong[C \= eq(A, B)]; renvoie un tableau logique avec des éléments égaux à#strong[true]; lorsque les tableaux A et B sont égaux.

 #strong[eq]; compare à la fois les parties réelles et imaginaires des tableaux numériques.

 Lorsque les entrées sont des tableaux sparse numériques ou logiques, le résultat est un tableau sparse logique. Les opérandes sparse single et single-complex sont pris en charge.


== Exemples

``````matlab
eye(2,2) == ones(2, 2)
``````

``````matlab
0 == i
``````

``````matlab
'Nelson' == 'Noslen'
``````

``````matlab
"Nelson" == "Noslen"
``````

``````matlab
'Nelson' == 'l'
``````

``````matlab
eq(0.8-0.6-0.2, 0)
``````

``````matlab
S = sparse(single([1 + 2i 0; 0 3]));
R = S == single([1 + 2i 5; 0 0])
``````


== Voir aussi

#nlink(<operators:ne>)[ne];, #nlink(<operators:lt>)[lt];, #nlink(<operators:le>)[le];, #nlink(<operators:gt>)[gt];, #nlink(<operators:ge>)[ge];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [opérandes sparse single et single-complex pris en charge.],
)

// Auteur: Allan CORNET
