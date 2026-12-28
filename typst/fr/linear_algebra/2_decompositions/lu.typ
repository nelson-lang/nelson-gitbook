#import "../nelson_help.typ": *

= lu <linear_algebra:2_decompositions.lu>

Factorisation LU d'une matrice.

== Syntaxe

- #raw("[L, U] = lu(A)");
- #raw("[L, U, P] = lu(A)");
- #raw("Y = lu(A)");
- #raw("[L, U, p] = lu(A, outputForm)");
- #raw("[L, U, P, Q] = lu(S)");
- #raw("[L, U, P, Q, D] = lu(S)");
- #raw("[L, U, P] = lu(S, thresh)");
- #raw("[L, U, P, Q] = lu(S, thresh, outputForm)");

== Argument d'entrée

/ A: une matrice, carrée ou non : simple ou double précision, réelle ou complexe, pleine ou creuse.
/ outputForm: un vecteur de caractères ou une chaîne : 'matrix' (par défaut) ou 'vector'. Le début de l'un de ces mots suffit, sans tenir compte de la casse.
/ S: une matrice creuse : simple ou double précision, réelle ou complexe.
/ thresh: seuil de pivot entre 0 et 1 : un scalaire avec trois sorties ou moins (1 par défaut), un scalaire ou un vecteur de deux éléments avec quatre ou cinq sorties (\[0.1, 0.001\] par défaut).

== Argument de sortie

/ L: Facteur triangulaire inférieur : matrice (même type que A)
/ U: Facteur triangulaire supérieur : matrice (même type que A).
/ P: Permutation des lignes : matrice réelle (même précision que A), ou vecteur ligne de double si outputForm vaut 'vector'.
/ Q: Permutation des colonnes : matrice creuse réelle (même précision que S), ou vecteur ligne de double si outputForm vaut 'vector'.
/ D: Mise à l'échelle des lignes : matrice diagonale creuse réelle (même précision que S).

== Description

#strong[\[L, U\] \= lu(A)]; décompose une matrice pleine #strong[A]; en deux matrices : une matrice triangulaire supérieure #strong[U]; et une matrice triangulaire inférieure permutée #strong[L];.

 Cette factorisation satisfait l'équation #strong[A \= L \* U];.

 #strong[\[L, U, P\] \= lu(A)]; : avec trois arguments de sortie, la fonction fournit une matrice de permutation #strong[P]; en plus de la matrice triangulaire inférieure unitaire #strong[L]; et de la matrice triangulaire supérieure #strong[U];.

 Cette factorisation s'exprime comme #strong[A \= P'LU];, où #strong[L]; est triangulaire inférieure unitaire et #strong[U]; est triangulaire supérieure.

 Les matrices sparse single et sparse single complexes sont prises en charge. Les facteurs retournés conservent le stockage sparse et la précision de l'entrée.

 Avec #strong[outputForm]; égal à #strong['vector'];, #strong[P]; est retourné sous la forme d'un vecteur ligne #strong[p]; d'indices de lignes tel que #strong[A(p, :) \= L \* U];.

 #strong[\[L, U, P, Q\] \= lu(S)]; pour une matrice creuse #strong[S]; retourne aussi une permutation des colonnes #strong[Q]; choisie pour garder #strong[L]; et #strong[U]; creuses, avec #strong[P \* S \* Q \= L \* U];.

 #strong[\[L, U, P, Q, D\] \= lu(S)]; retourne aussi une matrice diagonale de mise à l'échelle #strong[D]; avec #strong[P \* (D \\ S) \* Q \= L \* U];. Chaque terme diagonal de #strong[D]; est la somme des valeurs absolues (|partie réelle| + |partie imaginaire|) d'une ligne de #strong[S];, ou 1 pour une ligne vide.

 #strong[thresh]; règle le choix du pivot pour les matrices creuses. Avec trois sorties ou moins, la ligne courante reste le pivot si son module vaut au moins #strong[thresh]; fois le plus grand candidat ; 1 donne le pivot partiel. Avec quatre ou cinq sorties, #strong[thresh(1)]; est la tolérance de pivot entre les lignes et #strong[thresh(2)]; la tolérance pour garder un pivot diagonal. Des valeurs faibles favorisent le creux au détriment de la stabilité numérique.

 Avec #strong[outputForm]; égal à #strong['vector'];, #strong[Q]; est aussi retourné sous la forme d'un vecteur ligne #strong[q]; tel que #strong[S(p, q) \= L \* U];.

 Pour une matrice creuse, une colonne sans pivot utilisable donne un zéro sur la diagonale de #strong[U]; ; aucune erreur n'est levée.

 Les valeurs #strong[NaN]; et #strong[Inf]; sont acceptées et se propagent dans les facteurs. Le pivot est le premier élément de plus grand module de sa colonne : un #strong[NaN]; ne devient pivot que s'il est le premier candidat.

 Pour une matrice #strong[A]; creuse avec trois sorties ou moins, un candidat #strong[NaN]; est toujours choisi comme pivot, celui de plus petit indice de ligne en premier. Avec quatre ou cinq sorties, un #strong[NaN]; dans la colonne fait échouer le test de seuil pour toutes les lignes, et le pivot est l'élément diagonal ou la ligne qui a le moins d'éléments.

 Les matrices pleines d'au plus 16 lignes et colonnes (8 pour des données complexes) sont factorisées par un algorithme non bloqué qui arrondit chaque opération dans un ordre fixe, sans multiplication-addition fusionnée : les facteurs sont les mêmes sur toutes les plateformes. Les matrices plus grandes utilisent LAPACK.


== Fonction(s) utilisée(s)

LAPACK dgetrf, LAPACK sgetrf, LAPACK zgetrf, LAPACK cgetrf

== Exemples

``````matlab
A = magic(5)
[L, U] = lu(A)
L * U

``````

``````matlab
A = magic(5)
[L, U, P] = lu(A);
subplot(1, 2, 1)
spy(L)
title('L factor')
subplot(1, 2, 2)
spy(U)
title('U factor')

``````


#align(center)[#image("lu.svg")]
Factorisation LU sparse single.

``````matlab
A = sparse(single([4 1; 2 3]));
[L, U, P] = lu(A)
``````

Permutation des lignes sous forme de vecteur.

``````matlab
A = [2 1 0; 4 3 1; 1 5 9];
[L, U, p] = lu(A, 'vector')
A(p, :) - L * U
``````

Factorisation creuse avec permutation des colonnes et mise à l'échelle des lignes.

``````matlab
S = sparse([4 1 0 0; 1 5 2 0; 0 2 6 3; 1 0 3 7]);
[L, U, P, Q, D] = lu(S);
norm(full(P * (D \ S) * Q - L * U), 1)
[L, U, p, q] = lu(S, 'vector');
norm(full(S(p, q) - L * U), 1)
``````


== Voir aussi

#nlink(<linear_algebra:5_matrix_properties.cond>)[cond];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.1.0], [version initiale],
  [2.0.0], [prise en charge des matrices sparse single et sparse single complexes.],
  [2.0.0], [ajout de outputForm 'matrix' ou 'vector'],
  [2.0.0], [ajout de quatre et cinq sorties et du seuil de pivot pour les matrices creuses],
)

// Auteur: Allan CORNET
