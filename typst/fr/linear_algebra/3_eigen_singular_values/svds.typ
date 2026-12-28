#import "../nelson_help.typ": *

= svds <linear_algebra:3_eigen_singular_values.svds>

Valeurs singulières et vecteurs singuliers sélectionnés d'une matrice creuse.

== Syntaxe

- #raw("s = svds(A)");
- #raw("s = svds(A, k)");
- #raw("s = svds(A, k, which)");
- #raw("s = svds(A, k, sigma)");
- #raw("s = svds(A, k, sigma, Name, Value)");
- #raw("[U, S, V, flag] = svds(...)");

== Argument d'entrée

/ A: une matrice pleine ou creuse double, single, complexe double ou complexe single.
/ k: un entier positif ou nul. Par défaut min(6, min(size(A))) ; les valeurs plus grandes sont ramenées à min(size(A)).
/ which: une chaîne : 'largest' ou 'lm' pour les plus grandes valeurs singulières, 'smallest' ou 'sm' pour les plus petites valeurs singulières.
/ sigma: un scalaire réel : les valeurs singulières les plus proches de #strong[sigma]; sont renvoyées.
/ Name, Value: paires nom-valeur optionnelles, insensibles à la casse : 'LeftStartVector' (vecteur fini non nul de longueur size(A, 1)) et 'RightStartVector' (vecteur fini non nul de longueur size(A, 2)), vecteurs initiaux de l'itération, aléatoires par défaut ; ils doivent être réels lorsque #strong[A]; est réelle, et un vecteur en simple précision sélectionne la tolérance par défaut de la simple précision. 'Tolerance' (tolérance de convergence d'ARPACK, scalaire réel positif ou nul, 1e-10 par défaut, ou 1e-5 pour les entrées en simple précision ; 0 sélectionne la précision machine), 'MaxIterations' (entier positif, nombre maximal d'itérations de redémarrage d'ARPACK, 100 par défaut) et 'SubspaceDimension' (nombre de vecteurs de la base de Lanczos, max(3\*k, 15) par défaut, limité à min(size(A)) ; il doit être compris entre k + 2 et min(size(A))).

== Argument de sortie

/ s: valeurs singulières sélectionnées retournées dans un vecteur colonne dense par ordre décroissant.
/ U: matrice dense dont les colonnes sont les vecteurs singuliers gauches sélectionnés.
/ S: matrice diagonale dense contenant les valeurs singulières sélectionnées.
/ V: matrice dense dont les colonnes sont les vecteurs singuliers droits sélectionnés.
/ flag: 0 quand toutes les valeurs singulières demandées ont convergé, 1 sinon.

== Description

#strong[svds]; calcule des valeurs singulières sélectionnées et, optionnellement, les vecteurs singuliers correspondants d'une matrice creuse flottante.

 Pour une matrice #strong[A];, les facteurs retournés vérifient :

 #latex("A V = U S"); Les matrices hautes utilisent le plus petit problème normal possible, et les matrices larges utilisent le problème normal transpose correspondant.

 Lorsque le backend optionnel ARPACK n'est pas disponible, #strong[svds]; utilise un fallback dense pour les petites matrices creuses. Les matrices creuses plus grandes nécessitent toujours ARPACK afin d'éviter une utilisation mémoire excessive.

 Lorsque ARPACK atteint sa limite d'itérations avant que toutes les valeurs singulières demandées aient convergé, #strong[svds]; renvoie celles qui ont convergé et met les autres (ainsi que leurs vecteurs singuliers) à NaN. Sans la sortie #strong[flag];, un avertissement #strong[Nelson:svds:notAllConverged]; indique combien ont convergé.

 Augmenter #strong[MaxIterations]; ou #strong[SubspaceDimension]; aide généralement #strong[svds]; à converger ; un sous-espace plus grand demande plus de mémoire par itération. Une #strong[Tolerance]; plus grande converge en moins d'itérations mais renvoie des valeurs moins précises. Pour une matrice ayant au moins autant de lignes que de colonnes, #strong[RightStartVector]; est utilisé, sinon #strong[LeftStartVector]; ; lorsque seul l'autre est donné, il est multiplié par #strong[A]; (ou sa transposée conjuguée) pour obtenir un vecteur de départ. Des vecteurs de départ fixés rendent les résultats reproductibles. Les paires nom-valeur peuvent suivre #strong[A];, #strong[k]; ou #strong[sigma];. Les options sont toujours vérifiées, mais seul le backend ARPACK les utilise : les matrices pleines et les décompositions denses les ignorent.

 Les entrées sparse single et sparse single complexes sont acceptées. Le problème de valeurs singulières sélectionne est calculé par le backend sparse en double précision, puis les sorties denses sont reconverties en single ou single complexe lorsque cela s'applique.

 Les matrices pleines sont décomposées directement. Les matrices creuses utilisent le solveur itératif quand #strong[k]; est plus petit que la plus petite dimension, et la décomposition dense sinon.

 Avec 'smallest' ou un #strong[sigma]; numérique, les valeurs singulières choisies sont tout de même renvoyées par ordre décroissant.


== Exemples

``````matlab
A = sparse([1 0 0; 0 2 0; 3 0 0; 0 4 0; 0 0 5]);
s = svds(A, 2)
[U, S, V] = svds(A, 2, 'smallest')

``````

``````matlab
A = sparse([1 + 1i 0 0; 0 2i 0; 3 0 0; 0 4 0; 0 0 5i]);
s = svds(A, 2)

``````

``````matlab
A = sparse(single([1 + 1i 0 0; 0 2i 0; 3 0 0; 0 4 0; 0 0 5i]));
s = svds(A, 2)

``````

``````matlab
A = sparse(diag(1:1000));
[U, S, V, flag] = svds(A, 3, 'MaxIterations', 1);
diag(S)
flag
[U, S, V, flag] = svds(A, 3, 'SubspaceDimension', 40, 'MaxIterations', 500);
diag(S)
flag

``````


== Voir aussi

#nlink(<linear_algebra:3_eigen_singular_values.svd>)[svd];, #nlink(<linear_algebra:3_eigen_singular_values.eigs>)[eigs];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [fallback dense ajouté pour les petites matrices creuses lorsque ARPACK n'est pas disponible.],
  [2.0.0], [entrées sparse single et sparse single complexes prises en charge via le backend sparse en double précision.],
  [2.0.0], [matrices pleines, sigma numérique, sortie flag et k jusqu'à min(size(A)) pris en charge.],
  [2.0.0], [les valeurs singulières qui n'ont pas convergé sont renvoyées à NaN avec un avertissement au lieu d'une erreur.],
  [2.0.0], [options nom-valeur 'LeftStartVector', 'RightStartVector', 'Tolerance', 'MaxIterations' et 'SubspaceDimension' ajoutées.],
)

// Auteur: Allan CORNET
