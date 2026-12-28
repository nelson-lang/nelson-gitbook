#import "nelson_help.typ": *

= paddata <data_analysis:paddata>

Complète des données jusqu'à une longueur donnée.

== Syntaxe

- #raw("B = paddata(A, m)");
- #raw("B = paddata(A, m, Name, Value)");

== Argument d'entrée

/ A: un tableau : numérique, logique, char, string ou cellule.
/ m: longueur cible : un scalaire, ou un vecteur avec une longueur par dimension.
/ Pattern: #strong['constant']; (par défaut), #strong['edge'];, #strong['circular'];, #strong['flip']; ou #strong['reflect'];.
/ FillValue: valeur utilisée par le motif #strong['constant'];. Par défaut : 0, #strong[false];, #strong[char(0)];, une chaîne manquante ou une cellule vide.
/ Side: #strong['trailing']; (par défaut), #strong['leading']; ou #strong['both'];.
/ Dimension: #strong['auto']; (par défaut) ou les dimensions de calcul.

== Argument de sortie

/ B: le tableau complété.

== Description

#strong[B \= paddata(A, m)]; ajoute des valeurs pour que #strong[A]; ait la longueur #strong[m]; le long de sa première dimension non singleton. Les données déjà plus longues que #strong[m]; ne changent pas.

 #strong['edge']; répète les valeurs extrêmes, #strong['circular']; répète les données périodiquement, #strong['flip']; les reflète en incluant les valeurs extrêmes et #strong['reflect']; les reflète sans les répéter.

 Avec #strong['Side', 'both'];, #strong[floor(r\/2)]; valeurs sont ajoutées au début et le reste à la fin, #strong[r]; étant le nombre à ajouter.


== Exemple

``````matlab
paddata(1:3, 5)
paddata(1:3, 8, 'Pattern', 'reflect')
paddata([1 2; 3 4], [3 4], 'FillValue', NaN)
``````


== Voir aussi

#nlink(<data_analysis:trimdata>)[trimdata];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
