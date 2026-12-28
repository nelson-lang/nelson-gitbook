#import "../nelson_help.typ": *

= condest <linear_algebra:5_matrix_properties.condest>

Estimation du nombre de condition en norme 1.

== Syntaxe

- #raw("c = condest(A)");
- #raw("c = condest(A, t)");
- #raw("[c, v] = condest(A)");

== Argument d'entrée

/ A: une matrice numérique carrée.
/ t: nombre entier positif de vecteurs de test. La valeur par défaut est min(size(A, 1), 2).

== Argument de sortie

/ c: borne inférieure estimée du nombre de condition en norme 1.
/ v: vecteur noyau approche associé à l'estimation.

== Description

#strong[condest]; estime #strong[norm(A, 1) \* norm(inv(A), 1)]; sans former explicitement #strong[inv(A)];.

 L'implémentation utilise des resolutions répétées avec #strong[A]; et #strong[A'];, ce qui convient aux matrices sparse.

 Les matrices sparse double, sparse single, sparse double complexes et sparse single complexes sont prises en charge. Les entrées zéro stockées dans une matrice sparse ne contribuent pas au test de singularité structurelle.


== Exemple

``````matlab
A = sparse([4 1 0; 2 3 1; 0 1 2]);
[c, v] = condest(A)

``````


== Voir aussi

#nlink(<linear_algebra:5_matrix_properties.cond>)[cond];, #nlink(<linear_algebra:5_matrix_properties.rcond>)[rcond];, #nlink(<elementary_functions:2_elementary_math.normest>)[normest];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
  [2.0.0], [comportement sparse single et sparse single complexe documente.],
)

// Auteur: Allan CORNET
