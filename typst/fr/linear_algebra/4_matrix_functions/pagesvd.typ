#import "../nelson_help.typ": *

= pagesvd <linear_algebra:4_matrix_functions.pagesvd>

Décomposition en valeurs singulières page par page.

== Syntaxe

- #raw("S = pagesvd(X)");
- #raw("[U, S, V] = pagesvd(X)");
- #raw("[U, S, V] = pagesvd(X, 'econ')");
- #raw("[...] = pagesvd(..., outputForm)");

== Argument d'entrée

/ X: un tableau N-D single ou double.
/ 'econ': décomposition économique (#strong[0]; est aussi accepté).
/ outputForm: #strong['vector']; ou #strong['matrix']; : forme des valeurs singulières.

== Argument de sortie

/ S: valeurs singulières de chaque page, en colonne (forme vecteur) ou en matrice diagonale.
/ U: vecteurs singuliers à gauche de chaque page.
/ V: vecteurs singuliers à droite de chaque page.

== Description

#strong[S \= pagesvd(X)]; renvoie les valeurs singulières de chaque page #strong[X(:,:,i)]; par ordre décroissant, une colonne par page.

 #strong[\[U, S, V\] \= pagesvd(X)]; renvoie la décomposition complète #strong[X(:,:,i) \= U(:,:,i) \* S(:,:,i) \* V(:,:,i)'];, avec #strong[S]; sous forme de matrice par défaut.

 Avec #strong['econ'];, seuls les #strong[min(m, n)]; premiers vecteurs singuliers sont gardés. #strong[outputForm]; choisit la forme vecteur ou matrice de #strong[S]; quel que soit le nombre de sorties.


== Exemple

``````matlab
X = cat(3, [4 1; 2 3], [2 0; 1 5]);
S = pagesvd(X)
[U, S, V] = pagesvd(X, 'econ');
``````


== Voir aussi

#nlink(<linear_algebra:3_eigen_singular_values.svd>)[svd];, #nlink(<linear_algebra:4_matrix_functions.pagemtimes>)[pagemtimes];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
