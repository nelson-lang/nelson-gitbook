#import "../../nelson_help.typ": *

= compass <graphics:1_plots.5_vector_fields.compass>

Afficher des flèches depuis l'origine sur une grille polaire.

== Syntaxe

- #raw("compass(Z)");
- #raw("compass(U, V)");
- #raw("compass(..., LineSpec)");
- #raw("compass(..., nomPropriete, valeurPropriete)");
- #raw("compass(parent, ...)");
- #raw("h = compass(...)");

== Description

#strong[compass]; trace des flèches partant de l'origine vers les points cartésiens définis par les composantes fournies, sur une grille polaire.

 Avec une seule entrée complexe #strong[Z];, les parties réelles sont les composantes horizontales et les parties imaginaires les composantes verticales; cela équivaut à #strong[compass(real(Z), imag(Z))];.

 Avec deux entrées réelles #strong[U]; et #strong[V];, chaque couple (U, V) est un point cartésien et la flèche va de l'origine vers ce point. Lorsque #strong[U]; et #strong[V]; sont des matrices, une flèche est tracée pour chaque élément.

 Chaque vecteur est tracé comme un objet #strong[Line]; compose d'une hampe partant de l'origine et d'une pointe de flèche a deux segments, sur une grille polaire de référence. #strong[h \= compass(...)]; retourne un vecteur colonne d'objets #strong[Line];, un par vecteur.


== Exemples

Afficher des flèches depuis des valeurs complexes.

``````matlab
Z = [1 + 2i, 2 - 1i, -1 + 1i];
compass(Z);
``````


#align(center)[#image("compass_1.svg")]
Utiliser des composantes cartésiennes avec un style et des propriétés de ligne.

``````matlab
U = [1 3 2];
V = [2 1 -1];
h = compass(U, V, '-r');
set(h, 'LineWidth', 1.5);
``````


#align(center)[#image("compass_2.svg")]

== Voir aussi

#nlink(<graphics:1_plots.5_vector_fields.compassplot>)[compassplot];, #nlink(<graphics:1_plots.5_vector_fields.feather>)[feather];, #nlink(<graphics:1_plots.5_vector_fields.quiver>)[quiver];.
