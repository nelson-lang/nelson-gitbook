#import "nelson_help.typ": *

= interp2 <special_functions:interp2>

Interpolation de données grillées 2-D au format meshgrid

== Syntaxe

- #raw("Vq = interp2(X, Y, V, Xq, Yq)");
- #raw("Vq = interp2(V, Xq, Yq)");
- #raw("Vq = interp2(V)");
- #raw("Vq = interp2(V, k)");
- #raw("Vq = interp2(..., method)");
- #raw("Vq = interp2(..., method, extrapval)");

== Argument d'entrée

/ X, Y: Points de grille : vecteurs ou tableaux meshgrid.
/ V: Valeurs : matrice réelle ou complexe.
/ Xq, Yq: Points de requête.
/ method: 'linear', 'nearest', 'cubic', 'makima' ou 'spline'.
/ extrapval: Valeur scalaire retournée hors du domaine.

== Argument de sortie

/ Vq: Valeurs interpolées. Avec des vecteurs de requête d'orientations mixtes, les lignes suivent Yq et les colonnes Xq.

== Description

#strong[interp2]; interpole des données grillées 2-D avec les conventions meshgrid. La grille par défaut est X\=1:size(V,2), Y\=1:size(V,1).

 #strong[interp2(V)]; raffine la grille une fois. #strong[interp2(V,k)]; insère 2^k-1 points interpolés entre les échantillons; k\=0 retourne V.

 Les vecteurs de grille doivent être strictement monotones. Les valeurs complexes sont interpolées en separant parties réelle et imaginaire. Sans extrapval, les requêtes hors domaine retournent NaN pour linear, nearest et cubic; makima et spline extrapolent par défaut.

 Les méthodes cubiques N-D utilisent un stencil natif tensoriel a quatre points, avec repli linéaire sur les dimensions qui ont moins de quatre échantillons.


== Exemples

``````matlab
V = [1 2; 3 4];
Vq = interp2(V, 1.5, 1.5)
``````

``````matlab
V = [1 2; 3 4];
Vq = interp2(V, 1)
``````

``````matlab
V = [1 2; 3 4];
Vq = interp2(V, 0, 1.5, 'linear', -1)
``````

``````matlab
[X,Y] = meshgrid(-3:3);
V = peaks(X,Y);
[Xq,Yq] = meshgrid(-3:0.5:3);
Vq = interp2(X,Y,V,Xq,Yq,'linear');
``````


== Voir aussi

#nlink(<special_functions:interp1>)[interp1];, #nlink(<special_functions:interp3>)[interp3];, #nlink(<special_functions:interpn>)[interpn];, #nlink(<elementary_functions:1_array_creation_shape.meshgrid>)[meshgrid];.

// Auteur: Allan CORNET
