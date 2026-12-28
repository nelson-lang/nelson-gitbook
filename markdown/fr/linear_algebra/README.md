# Algèbre linéaire


    
Le module Algèbre Linéaire fournit des outils complets pour effectuer des calculs matriciels et vectoriels dans Nelson.

    
Il inclut des fonctions pour la factorisation, la décomposition, l'inversion et l'analyse de matrices, ainsi que des opérations sur les valeurs propres, valeurs singulières et sous-espaces.

    
Le module prend en charge des méthodes numériques avancées pour évaluer les propriétés des matrices, les nombres de condition et les transformations, permettant des solutions efficaces et précises pour un large éventail de problèmes d'algèbre linéaire.

  

## Systèmes linéaires


    
Fonctions pour résoudre, analyser et mesurer des systèmes linéaires et quantités vectorielles ou matricielles.

  

### Functions

- [cumtrapz](1_linear_systems/cumtrapz.md) - Intégration numérique cumulative par la méthode des trapezes.
- [curl](1_linear_systems/curl.md) - Rotationnel et vitesse angulaire d'un champ de vecteurs.
- [del2](1_linear_systems/del2.md) - Laplacien discret.
- [det](1_linear_systems/det.md) - Déterminant d'une matrice.
- [diff](1_linear_systems/diff.md) - Différences et dérivées approximatives.
- [gradient](1_linear_systems/gradient.md) - Gradient numérique.
- [inv](1_linear_systems/inv.md) - Inverse de matrice.
- [kron](1_linear_systems/kron.md) - Produit tensoriel de Kronecker.
- [linsolve](1_linear_systems/linsolve.md) - Résout un système d'équations linéaires.
- [lscov](1_linear_systems/lscov.md) - Solution des moindres carrés avec covariance connue.
- [lsqminnorm](1_linear_systems/lsqminnorm.md) - Solution des moindres carrés de norme minimale d'un système linéaire.
- [null](1_linear_systems/null.md) - Noyau d'une matrice
- [orth](1_linear_systems/orth.md) - Base orthonormée de l'espace image d'une matrice.
- [rank](1_linear_systems/rank.md) - Rang d'une matrice.
- [rref](1_linear_systems/rref.md) - Élimination de Gauss-Jordan (forme échelonnée réduite).
- [subspace](1_linear_systems/subspace.md) - Angle entre deux sous-espaces.
- [tensorprod](1_linear_systems/tensorprod.md) - Produits tensoriels entre deux tableaux.
- [trace](1_linear_systems/trace.md) - Trace d'une matrice.
- [trapz](1_linear_systems/trapz.md) - Intégration numérique par la méthode des trapezes.
- [vecnorm](1_linear_systems/vecnorm.md) - Norme par vecteur.

## Décompositions


    
Fonctions de factorisation matricielle et de rotation plane.

  

### Functions

- [chol](2_decompositions/chol.md) - Factorisation de Cholesky.
- [decomposition](2_decompositions/decomposition.md) - Décomposition d'une matrice pour résoudre plusieurs systèmes linéaires.
- [hess](2_decompositions/hess.md) - Forme de Hessenberg d'une matrice carrée.
- [lu](2_decompositions/lu.md) - Factorisation LU d'une matrice.
- [planerot](2_decompositions/planerot.md) - Rotation plane de Givens.
- [qr](2_decompositions/qr.md) - Factorisation QR d'une matrice.

## Valeurs propres et valeurs singulières


    
Fonctions pour calculs de valeurs propres, valeurs singulières et formes de Schur.

  

### Functions

- [balance](3_eigen_singular_values/balance.md) - Mise à l'échelle diagonale pour améliorer la précision des valeurs propres.
- [cdf2rdf](3_eigen_singular_values/cdf2rdf.md) - Convertit une forme diagonale complexe en forme diagonale par blocs réelle.
- [eig](3_eigen_singular_values/eig.md) - Valeurs propres et vecteurs propres.
- [eigs](3_eigen_singular_values/eigs.md) - Valeurs propres et vecteurs propres sélectionnés d'une matrice creuse.
- [gsvd](3_eigen_singular_values/gsvd.md) - Décomposition en valeurs singulières généralisées.
- [ordeig](3_eigen_singular_values/ordeig.md) - Valeurs propres d'une matrice sous forme de Schur.
- [ordqz](3_eigen_singular_values/ordqz.md) - Réordonne les valeurs propres d'une décomposition de Schur généralisée.
- [ordschur](3_eigen_singular_values/ordschur.md) - Réordonne les valeurs propres d'une décomposition de Schur.
- [qz](3_eigen_singular_values/qz.md) - Décomposition de Schur généralisée.
- [rsf2csf](3_eigen_singular_values/rsf2csf.md) - Convertit la forme de Schur réelle en forme de Schur complexe.
- [schur](3_eigen_singular_values/schur.md) - Décomposition de Schur.
- [svd](3_eigen_singular_values/svd.md) - Décomposition en valeurs singulières (SVD).
- [svds](3_eigen_singular_values/svds.md) - Valeurs singulières et vecteurs singuliers sélectionnés d'une matrice creuse.

## Fonctions matricielles


    
Fonctions qui évaluent des fonctions élémentaires sur des matrices.

  

### Functions

- [expm](4_matrix_functions/expm.md) - Calcule l'exponentielle matricielle d'une matrice carrée.
- [logm](4_matrix_functions/logm.md) - Calcule le logarithme matriciel d'une matrice carrée.
- [pagectranspose](4_matrix_functions/pagectranspose.md) - Transposée conjuguée par page
- [pageinv](4_matrix_functions/pageinv.md) - Inverse matriciel par page
- [pagelsqminnorm](4_matrix_functions/pagelsqminnorm.md) - Solution des moindres carrés de norme minimale page par page.
- [pagemldivide](4_matrix_functions/pagemldivide.md) - Division matricielle à gauche page par page.
- [pagemrdivide](4_matrix_functions/pagemrdivide.md) - Division matricielle à droite page par page.
- [pagemtimes](4_matrix_functions/pagemtimes.md) - Multiplication matricielle par page
- [pagenorm](4_matrix_functions/pagenorm.md) - Norme matricielle ou vectorielle page par page.
- [pagepinv](4_matrix_functions/pagepinv.md) - Pseudo-inverse page par page.
- [pagesvd](4_matrix_functions/pagesvd.md) - Décomposition en valeurs singulières page par page.
- [pagetranspose](4_matrix_functions/pagetranspose.md) - Transposition par page
- [sqrtm](4_matrix_functions/sqrtm.md) - Calcule la racine carrée matricielle d'une matrice carrée.

## Propriétés matricielles


    
Fonctions pour estimations de conditionnement, contrôles de structure et propriétés matricielles.

  

### Functions

- [bandwidth](5_matrix_properties/bandwidth.md) - Largeur de bande inférieure et supérieure d'une matrice.
- [cond](5_matrix_properties/cond.md) - Nombre de condition pour l'inversion.
- [condeig](5_matrix_properties/condeig.md) - Nombre de condition relatif aux valeurs propres.
- [condest](5_matrix_properties/condest.md) - Estimation du nombre de condition en norme 1.
- [isbanded](5_matrix_properties/isbanded.md) - Détermine si une matrice est dans une largeur de bande spécifique.
- [ishermitian](5_matrix_properties/ishermitian.md) - Teste si une matrice est hermitienne ou skew-hermitienne.
- [issymmetric](5_matrix_properties/issymmetric.md) - Teste si une matrice est symétrique.
- [rcond](5_matrix_properties/rcond.md) - Nombre de condition inverse.

## Solveurs itératifs


    
Solveurs itératifs pour systèmes linéaires.

  

### Functions

- [bicg](6_iterative_solvers/bicg.md) - Méthode du gradient biconjugué pour systèmes linéaires sparse.
- [bicgstab](6_iterative_solvers/bicgstab.md) - Méthode des gradients biconjugués stabilises.
- [cgs](6_iterative_solvers/cgs.md) - Méthode du gradient conjugue carré pour systèmes linéaires sparse.
- [gmres](6_iterative_solvers/gmres.md) - Méthode du résidu minimal generalise.
- [lsmr](6_iterative_solvers/lsmr.md) - Méthode LSMR pour équations sparse et moindres carrés.
- [lsqr](6_iterative_solvers/lsqr.md) - Méthode LSQR pour équations sparse et moindres carrés.
- [minres](6_iterative_solvers/minres.md) - Méthode du résidu minimal pour systèmes sparse symétriques ou hermitiens.
- [pcg](6_iterative_solvers/pcg.md) - Méthode des gradients conjugues préconditionnés.
- [qmr](6_iterative_solvers/qmr.md) - Méthode du résidu quasi minimal pour systèmes linéaires sparse.
- [tfqmr](6_iterative_solvers/tfqmr.md) - Méthode du quasi-résidu minimal sans transposée.

## Préconditionneurs


    
Fonctions de factorisation incomplète utilisées comme préconditionneurs.

  

### Functions

- [ichol](7_preconditioners/ichol.md) - Factorisation de Cholesky incomplète.
- [ilu](7_preconditioners/ilu.md) - Factorisation LU incomplète.

