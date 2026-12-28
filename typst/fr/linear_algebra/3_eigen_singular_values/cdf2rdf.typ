#import "../nelson_help.typ": *

= cdf2rdf <linear_algebra:3_eigen_singular_values.cdf2rdf>

Convertit une forme diagonale complexe en forme diagonale par blocs réelle.

== Syntaxe

- #raw("[Vr, Dr] = cdf2rdf(V, D)");

== Argument d'entrée

/ V: matrice des vecteurs propres, telle que renvoyée par #strong[eig];.
/ D: matrice diagonale des valeurs propres d'une matrice réelle, telle que renvoyée par #strong[eig];.

== Argument de sortie

/ Vr: matrice réelle des vecteurs.
/ Dr: matrice réelle diagonale par blocs.

== Description

#strong[\[Vr, Dr\] \= cdf2rdf(V, D)]; remplace chaque paire conjuguée #strong[a + bi];, #strong[a - bi]; de la diagonale de #strong[D]; par le bloc réel #strong[\[a b; -b a\]];. Les deux colonnes correspondantes de #strong[V]; deviennent #strong[sqrt(2)]; fois les parties réelle et imaginaire de la première.

 Les valeurs propres réelles et leurs vecteurs sont conservés, et #strong[A \* Vr \= Vr \* Dr]; reste vrai.


== Exemple

``````matlab
A = [1 2 0; -2 1 0; 0 0 3];
[V, D] = eig(A);
[Vr, Dr] = cdf2rdf(V, D)
norm(A * Vr - Vr * Dr)
``````


== Voir aussi

#nlink(<linear_algebra:3_eigen_singular_values.eig>)[eig];, #nlink(<linear_algebra:3_eigen_singular_values.rsf2csf>)[rsf2csf];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
