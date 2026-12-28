#import "../nelson_help.typ": *

= candexch <statistics:9_design_of_experiments.candexch>

Sélection D-optimale de lignes depuis un ensemble candidat.

== Syntaxe

- #raw("rlist = candexch(C, nrows)");
- #raw("rlist = candexch(C, nrows, 'Name', value)");

== Argument d'entrée

/ C: matrice candidate. Chaque ligne représente un essai candidat.
/ nrows: entier positif indiquant le nombre de lignes à sélectionner.

== Argument de sortie

/ rlist: indices des lignes sélectionnées dans C.

== Description

#strong[candexch]; sélectionne des lignes dans une matrice candidate avec une recherche par échange de lignes qui améliore le déterminant de X' \* X.

 Les options nom-valeur prises en charge sont 'AvoidDuplicates', 'Display', 'InitialDesign', 'MaxIterations', 'Options', 'FixedRows' et 'NumTries'. Les champs d'options parallèles sont acceptés et l'exécution reste série.


== Fonction(s) utilisée(s)

candgen rowexch cordexch daugment

== Exemple

Sélectionner deux lignes dans un ensemble candidat.

``````matlab
C = [ones(4, 1) (0:3)'];
rlist = candexch(C, 2, 'Display', 'off', 'AvoidDuplicates', true)
``````

