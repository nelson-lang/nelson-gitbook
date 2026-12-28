#import "nelson_help.typ": *

= trimdata <data_analysis:trimdata>

Tronque des données à une longueur donnée.

== Syntaxe

- #raw("B = trimdata(A, m)");
- #raw("B = trimdata(A, m, Name, Value)");

== Argument d'entrée

/ A: un tableau : numérique, logique, char, string ou cellule.
/ m: longueur cible : un scalaire, ou un vecteur avec une longueur par dimension.
/ Side: #strong['trailing']; (par défaut), #strong['leading']; ou #strong['both'];.
/ Dimension: #strong['auto']; (par défaut) ou les dimensions de calcul.

== Argument de sortie

/ B: le tableau tronqué.

== Description

#strong[B \= trimdata(A, m)]; retire les derniers éléments pour que #strong[A]; ait la longueur #strong[m]; le long de sa première dimension non singleton. Les données déjà plus courtes que #strong[m]; ne changent pas.

 Quand #strong[m]; est un vecteur, #strong[m(k)]; est la longueur le long de la dimension #strong[k];.

 Avec #strong['Side', 'leading']; les premiers éléments sont retirés. Avec #strong['both'];, #strong[floor(r\/2)]; éléments sont retirés au début et le reste à la fin, #strong[r]; étant le nombre à retirer.


== Exemple

``````matlab
trimdata(1:6, 4)
trimdata(1:6, 3, 'Side', 'both')
trimdata(magic(4), [2 3])
``````


== Voir aussi

#nlink(<data_analysis:paddata>)[paddata];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
