#import "../../nelson_help.typ": *

= transformPointsInverse <image_processing:3_geometry_registration_3d.6_geometric_transforms.transformPointsInverse>

Applique une transformation géométrique inverse a des points.

== Syntaxe

- #raw("[u, v] = transformPointsInverse(tform, x, y)");
- #raw("U = transformPointsInverse(tform, X)");
- #raw("[u, v, w] = transformPointsInverse(tform, x, y, z)");

== Argument d'entrée

/ tform: Structure de transformation géométrique créée par affine2d, affine3d ou projective2d.
/ x, y, z: Tableaux de coordonnées de même taille. Fournir x et y pour une transformation 2-D, ou x, y et z pour une transformation 3-D.
/ X: Matrice de points compactée avec une colonne par dimension : N-by-2 en 2-D, N-by-3 en 3-D.

== Argument de sortie

/ u, v, w: Tableaux de coordonnées transformées, de même taille que les entrées correspondantes.
/ U: Matrice compactée des points transformés, de même taille que X.

== Description

Applique l'inverse de la transformation géométrique contenue dans #strong[tform]; a un ensemble de points, selon la convention vecteur ligne #strong[\[u ... 1\] \= \[x ... 1\] \* inv(tform.T)];. Pour une transformation projective, le résultat est normalisé par sa coordonnée homogène.

 Les points peuvent être fournis soit comme des tableaux de coordonnées distincts de même taille, soit comme une seule matrice compactée avec une colonne par dimension. C'est l'opération inverse de #strong[transformPointsForward];.


== Exemple

Le direct puis l'inverse forment un aller-retour

``````matlab
tform = affine2d([cosd(30) sind(30) 0; -sind(30) cosd(30) 0; 0 0 1]);
[x, y] = transformPointsForward(tform, 1.5, -0.5);
[u, v] = transformPointsInverse(tform, x, y)
``````


== Voir aussi

#nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.transformPointsForward>)[transformPointsForward];, #nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.affine2d>)[affine2d];, #nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.affine3d>)[affine3d];, #nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.projective2d>)[projective2d];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET
