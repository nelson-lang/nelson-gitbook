#import "nelson_help.typ": *

= validateattributes <validators:validateattributes>

Vérifie les classes et attributs demandes pour un tableau.

== Syntaxe

- #raw("validateattributes(A, classes, attributes)");
- #raw("validateattributes(A, classes, attributes, argIndex)");
- #raw("validateattributes(A, classes, attributes, funcName)");
- #raw("validateattributes(A, classes, attributes, funcName, varName)");
- #raw("validateattributes(A, classes, attributes, funcName, varName, argIndex)");

== Argument d'entrée

/ A: tableau ou objet à vérifier.
/ classes: noms de classes acceptés, sous forme de vecteur de caractères, tableau de chaînes ou cellule de vecteurs de caractères.
/ attributes: attributs requis, sous forme de cellule ou tableau de chaînes. Les attributs qui demandent une valeur doivent être suivis immédiatement par cette valeur.
/ argIndex: entier positif utilisé dans les messages d'erreur pour indiquer la position de l'argument.
/ funcName: nom de fonction utilisé dans les identifiants d'erreur générés.
/ varName: nom de variable utilisé dans les messages d'erreur générés.

== Description

#strong[validateattributes]; émet une erreur si #strong[A]; n'appartient pas a au moins une classe demandée ou ne satisfait pas tous les attributs demandes. La fonction ne renvoie aucune sortie lorsque la vérification réussit.

 #strong[classes]; accepte les noms de classes concrètes et les noms de classes personnalisées testés avec #strong[isa];. Les alias #strong[numeric];, #strong[integer]; et #strong[float]; sont aussi pris en charge.

 Les attributs de forme pris en charge sont #strong[2d];, #strong[3d];, #strong[column];, #strong[row];, #strong[scalar];, #strong[scalartext];, #strong[vector];, #strong[square];, #strong[diag];, #strong[nonempty]; et #strong[nonsparse];.

 Les attributs de taille avec valeur sont #strong[size];, #strong[numel];, #strong[ncols];, #strong[nrows]; et #strong[ndims];. Pour #strong[size];, utilisez #strong[NaN]; dans une dimension attendue pour ignorer cette dimension.

 Les attributs de valeur pris en charge sont #strong[finite];, #strong[nonnan];, #strong[binary];, #strong[even];, #strong[odd];, #strong[integer];, #strong[real];, #strong[nonnegative];, #strong[nonpositive];, #strong[negative];, #strong[nonzero]; et #strong[positive];.

 Les attributs de plage sont #strong[\>];, #strong[\>\=];, #strong[\<]; et #strong[\<\=];. La valeur de comparaison doit suivre le nom de l'attribut.

 Les attributs de monotonie sont #strong[decreasing];, #strong[increasing];, #strong[nondecreasing]; et #strong[nonincreasing];. La monotonie est vérifiée colonne par colonne.


== Exemples

Vérifier une classe, une forme et des valeurs.

``````matlab
validateattributes([1 2 3], {'numeric'}, {'row', 'vector', 'positive'})
``````

Vérifier une taille partiellement spécifiée.

``````matlab
A = ones(2, 3, 4);
validateattributes(A, {'numeric'}, {'3d', 'size', [2 NaN 4], 'ndims', 3})
``````

Vérifier la monotonie colonne par colonne.

``````matlab
A = [1 4; 2 4; 3 5];
validateattributes(A, {'numeric'}, {'nondecreasing'})
``````

Utiliser la vérification dans un analyseur d'entrées.

``````matlab
p = inputParser();
addRequired(p, 'name', @(x) validateattributes(x, {'char'}, {'nonempty'}));
addOptional(p, 'id', 1, @(x) validateattributes(x, {'numeric'}, {'scalar', 'positive'}));
parse(p, 'item', 3);
p.Results
``````


== Voir aussi

#nlink(<validators:validatestring>)[validatestring];, #nlink(<validators:inputParser>)[inputParser];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET
