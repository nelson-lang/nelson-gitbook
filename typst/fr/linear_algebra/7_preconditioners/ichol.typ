#import "../nelson_help.typ": *

= ichol <linear_algebra:7_preconditioners.ichol>

Factorisation de Cholesky incomplète.

== Syntaxe

- #raw("L = ichol(A)");
- #raw("L = ichol(A, opts)");

== Argument d'entrée

/ A: une matrice carrée sparse flottante réelle symétrique ou complexe hermitienne.
/ opts: une structure scalaire avec les champs optionnels type, droptol, diagcomp, michol et shape.

== Argument de sortie

/ L: facteur sparse triangulaire inférieur ou supérieur de Cholesky incomplet.

== Description

#strong[ichol]; calcule un facteur sparse triangulaire inférieur #strong[L]; utilisable comme préconditionneur.

 La matrice d'entrée doit être symétrique définie positive pour les données réelles ou hermitienne définie positive pour les données complexes.

 #strong[opts.type]; peut valoir 'nofill' ou 'ict'. La valeur par défaut est 'nofill'.

 #strong[opts.droptol]; est un scalaire positif ou nul utilisé par le mode 'ict'. La valeur par défaut est #strong[0];. Les entrées dont le module est inférieur au seuil relatif à l'échelle de colonne sont supprimées du facteur incomplet.

 #strong[opts.diagcomp]; applique une compensation diagonale relative avant la factorisation. Cela peut rendre utilisables comme préconditionneurs des matrices définies positives limites ou des matrices hermitiennes difficiles, sans modifier la matrice sparse d'entrée.

 #strong[opts.michol]; peut valoir 'on' ou 'off'. En mode 'ict', la variante modifiée reporte les entrées structurelles abandonnées sur la diagonale afin de mieux conserver les sommes de lignes.

 #strong[opts.shape]; peut valoir 'lower' ou 'upper'. La valeur par défaut est 'lower'.

 Les valeurs textuelles d'options comme #strong[opts.type];, #strong[opts.michol]; et #strong[opts.shape]; peuvent être des vecteurs lignes de caractères ou des string scalars.

 Les matrices sparse double, single, double complexes et single complexes sont prises en charge. Le facteur retourne conserve la classe numérique d'entrée.

 Le facteur peut être utilisé directement comme préconditionneur pour #strong[pcg];, par exemple #strong[pcg(A, b, tol, maxit, L, L')];.

 Les matrices non symétriques, non hermitiennes, avec diagonale structurellement nulle, ou non définies positives sont rejetées avec un message explicite.


== Exemples

``````matlab
A = sparse([4 -1 0; -1 4 -1; 0 -1 3]);
L = ichol(A)
full(L * L')

``````

ICT avec suppression d'entrées.

``````matlab
A = sparse([4 -1 0; -1 4 -1; 0 -1 3]);
opts.type = 'ict';
opts.droptol = 0.6;
L = ichol(A, opts)

``````

``````matlab
A = sparse([4 -1 0; -1 4 -1; 0 -1 3]);
opts.shape = 'upper';
R = ichol(A, opts)

``````

Factorisation ICT sparse single complexe.

``````matlab
A = sparse(single([4 1i; -1i 3]));
opts.type = 'ict';
opts.droptol = 0;
L = ichol(A, opts)
b = single([1 + 2i; 3 - 1i]);
[x, flag] = pcg(A, b, 1e-6, 20, L, L')
``````

Compensation diagonale pour une matrice sparse hermitienne difficile.

``````matlab
A = sparse([1 2 + 1i; 2 - 1i 1]);
opts.diagcomp = 3;
L = ichol(A, opts);
full(L * L')

``````


== Voir aussi

#nlink(<linear_algebra:6_iterative_solvers.pcg>)[pcg];, #nlink(<linear_algebra:2_decompositions.chol>)[chol];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
  [2.0.0], [prise en charge des matrices sparse single et sparse single complexes, du mode ict, de diagcomp, de shape, des options string scalar et de l'utilisation comme préconditionneur.],
)

// Auteur: Allan CORNET
