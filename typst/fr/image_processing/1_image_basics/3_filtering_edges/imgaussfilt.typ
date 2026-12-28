#import "../../nelson_help.typ": *

= imgaussfilt <image_processing:1_image_basics.3_filtering_edges.imgaussfilt>

Applique un filtrage gaussien a une image.

== Syntaxe

- #raw("B = imgaussfilt(A)");
- #raw("B = imgaussfilt(A, sigma)");
- #raw("B = imgaussfilt(__, 'FilterSize', filterSize)");
- #raw("B = imgaussfilt(__, 'Padding', pad)");
- #raw("B = imgaussfilt(__, 'FilterDomain', domain)");

== Argument d'entrée

/ A: Image 2-D en niveaux de gris, RGB, ou RGBA, numérique ou logique.
/ sigma: Scalaire fini positif ou vecteur a 2 éléments. La valeur par défaut est 0.5.
/ FilterSize: Scalaire ou vecteur a 2 éléments, positif et impair. Si omis, il est dérivé de sigma.
/ Padding: Mode de bord : 'replicate', 'symmetric', 'circular' ou un scalaire fini.
/ FilterDomain: Les valeurs acceptées sont 'auto', 'spatial' et 'frequency'. Le calcul utilise le domaine spatial.

== Argument de sortie

/ B: Image filtrée. La sortie préserve la classe d entrée pour les classes image courantes.

== Description

Applique un filtrage gaussien a une image 2-D ou à chaque plan d une image RGB\/RGBA.

 Les valeurs de sigma doivent être positives et FilterSize doit contenir des entiers positifs impairs.

 Les options prises en charge sont FilterSize, Padding et FilterDomain.


== Exemples

Appliquer un filtrage gaussien

``````matlab
I=peaks(64);
J=imgaussfilt(I,1.5);
figure; subplot(1,2,1); imagesc(I); title('Input');
subplot(1,2,2); imagesc(J); title('Gaussian filtered');
``````


#align(center)[#image("imgaussfilt_1.png")]
Spécifier la taille du filtre et le padding

``````matlab
A = [1 2; 3 4];
B = imgaussfilt(A, 0.5, 'FilterSize', [3 3], 'Padding', 0)
``````


== Voir aussi

#nlink(<image_processing:1_image_basics.3_filtering_edges.imfilter>)[imfilter];, #nlink(<image_processing:1_image_basics.3_filtering_edges.fspecial>)[fspecial];, #nlink(<image_processing:1_image_basics.3_filtering_edges.imboxfilt>)[imboxfilt];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
