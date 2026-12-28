#import "nelson_help.typ": *

= convn <data_analysis:convn>

Convolution N-D.

== Syntaxe

- #raw("C = convn(A, B)");
- #raw("C = convn(A, B, shape)");

== Argument d'entrée

/ A: un tableau N-D numérique, char ou logique.
/ B: un tableau N-D numérique, char ou logique.
/ shape: #strong['full']; (par défaut), #strong['same']; ou #strong['valid'];.

== Argument de sortie

/ C: la convolution : double, ou single si une entrée est single.

== Description

#strong[C \= convn(A, B)]; renvoie la convolution N-D de #strong[A]; et #strong[B];, de taille #strong[size(A) + size(B) - 1];.

 #strong['same']; garde la partie centrale de la taille de #strong[A];. #strong['valid']; garde seulement les valeurs calculées sans remplissage par des zéros, de taille #strong[max(size(A) - size(B) + 1, 0)];.

 Les entrées entières, char et logiques sont calculées en double. Deux entrées d'au plus deux dimensions utilisent #strong[conv2];.


== Exemple

``````matlab
A = reshape(1:8, 2, 2, 2);
C = convn(A, ones(2, 2, 2))
S = convn(A, ones(2, 1, 2), 'same')
``````


== Voir aussi

#nlink(<data_analysis:conv2>)[conv2];, #nlink(<data_analysis:conv>)[conv];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
