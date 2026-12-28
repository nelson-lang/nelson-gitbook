#import "../../nelson_help.typ": *

= fspecial <image_processing:1_image_basics.3_filtering_edges.fspecial>

Crée des filtres image 2D prédéfinis.

== Syntaxe

- #raw("H = fspecial(type)");
- #raw("H = fspecial('average', hsize)");
- #raw("H = fspecial('disk', radius)");
- #raw("H = fspecial('gaussian', hsize, sigma)");

== Argument d'entrée

/ type: Nom de famille de filtre : 'average', 'disk', 'gaussian', 'sobel', 'prewitt', 'laplacian' ou 'log'.
/ hsize: Taille du filtre pour 'average', 'gaussian' et 'log'. Elle peut être un scalaire ou un vecteur à deux éléments entiers positifs.
/ radius: Rayon non négatif du disque utilisé avec le type 'disk'.
/ sigma: Écart type positif utilisé avec le type 'gaussian' ou 'log'.
/ alpha: Scalaire fini dans l'intervalle \[0, 1\] utilise avec le type 'laplacian'.

== Argument de sortie

/ H: Noyau de filtre 2D prédéfini renvoye sous forme de matrice double.

== Description

Crée des filtres image 2D prédéfinis. Les types pris en charge incluent average, disk, gaussian, sobel, prewitt, laplacian et log.


== Exemple

Créer et afficher un filtre gaussien

``````matlab
H=fspecial('gaussian',[21 21],3);
figure; imagesc(H); g=linspace(0,1,64)'; colormap([g g g]); title('Gaussian filter');
``````


#align(center)[#image("fspecial_1.png")]

== Voir aussi

#nlink(<image_processing:1_image_basics.3_filtering_edges.imfilter>)[imfilter];, #nlink(<image_processing:1_image_basics.3_filtering_edges.imgaussfilt>)[imgaussfilt];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
