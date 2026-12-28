#import "../../nelson_help.typ": *

= transformPointsForward <image_processing:3_geometry_registration_3d.6_geometric_transforms.transformPointsForward>

Applique une transformation géométrique directe a des points.

== Syntaxe

- #raw("[x, y] = transformPointsForward(tform, u, v)");
- #raw("X = transformPointsForward(tform, U)");
- #raw("[x, y, z] = transformPointsForward(tform, u, v, w)");

== Argument d'entrée

/ tform: Structure de transformation géométrique créée par affine2d, affine3d ou projective2d.
/ u, v, w: Tableaux de coordonnées de même taille. Fournir u et v pour une transformation 2-D, ou u, v et w pour une transformation 3-D.
/ U: Matrice de points compactée avec une colonne par dimension : N-by-2 en 2-D, N-by-3 en 3-D.

== Argument de sortie

/ x, y, z: Tableaux de coordonnées transformées, de même taille que les entrées correspondantes.
/ X: Matrice compactée des points transformés, de même taille que U.

== Description

Applique la transformation géométrique directe contenue dans #strong[tform]; a un ensemble de points, selon la convention vecteur ligne #strong[\[x ... 1\] \= \[u ... 1\] \* tform.T];. Pour une transformation projective, le résultat est normalisé par sa coordonnée homogène.

 Les points peuvent être fournis soit comme des tableaux de coordonnées distincts de même taille, soit comme une seule matrice compactée avec une colonne par dimension.


== Exemple

Rotation de points de 30 degrés

``````matlab
tform = affine2d([cosd(30) sind(30) 0; -sind(30) cosd(30) 0; 0 0 1]);
[x, y] = transformPointsForward(tform, 1, 0)
``````


== Voir aussi

#nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.transformPointsInverse>)[transformPointsInverse];, #nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.affine2d>)[affine2d];, #nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.affine3d>)[affine3d];, #nlink(<image_processing:3_geometry_registration_3d.6_geometric_transforms.projective2d>)[projective2d];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET
