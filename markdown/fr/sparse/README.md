# Type sparse


    
Le module Type Sparse fournit des outils pour créer et manipuler des matrices creuses dans Nelson.

    
Il prend en charge le stockage et le calcul efficaces pour les matrices avec un grand nombre d'éléments zéro, y compris la conversion entre les représentations creuses et pleines, la génération de matrices creuses spéciales, et l'accès aux éléments non nuls.

    
Ce module permet une gestion efficace en mémoire de grands ensembles de données et des opérations numériques optimisées sur des structures creuses.

  

## Functions

- [IJV](IJV.md) - Retourne les triplets I,J,V d'une matrice sparse.
- [colperm](colperm.md) - Permutation de colonnes triée par nombre de non-zéros.
- [dmperm](dmperm.md) - Décomposition de Dulmage-Mendelsohn.
- [full](full.md) - Conversion de matrice sparse vers pleine.
- [nnz](nnz.md) - Retourne le nombre d'éléments non nuls.
- [nonzeros](nonzeros.md) - Éléments non nuls d'une matrice.
- [nzmax](nzmax.md) - Taille réservée pour les éléments non nuls.
- [spalloc](spalloc.md) - Crée une matrice sparse avec stockage réserve.
- [sparse](sparse.md) - Définition de matrice sparse.
- [spaugment](spaugment.md) - Construit une matrice sparse augmentée pour les moindres carrés.
- [spconvert](spconvert.md) - Convertit des données indexées en matrice sparse.
- [spdiags](spdiags.md) - Extrait ou crée les diagonales d'une matrice sparse.
- [speye](speye.md) - Matrice identité sparse.
- [spfun](spfun.md) - Applique une fonction aux éléments non nuls d'une matrice sparse.
- [spones](spones.md) - Remplace les éléments non nuls d'une matrice sparse par des uns.
- [sprand](sprand.md) - Matrice sparse aléatoire à distribution uniforme.
- [sprandn](sprandn.md) - Matrice sparse aléatoire à distribution normale.
- [sprandsym](sprandsym.md) - Matrice creuse symétrique aléatoire.
- [sprank](sprank.md) - Rang structurel d'une matrice.
- [symrcm](symrcm.md) - Permutation Reverse Cuthill-McKee.

