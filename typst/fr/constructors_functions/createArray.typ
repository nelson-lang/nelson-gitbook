#import "nelson_help.typ": *

= createArray <constructors_functions:createArray>

Crée un tableau rempli d'une valeur.

== Syntaxe

- #raw("A = createArray(n)");
- #raw("A = createArray(sz1, ..., szN)");
- #raw("A = createArray(sz)");
- #raw("A = createArray(..., classname)");
- #raw("A = createArray(..., 'like', p)");
- #raw("A = createArray(..., 'FillValue', v)");

== Argument d'entrée

/ n, sz1, ..., szN, sz: taille : n donne n x n, une liste de tailles ou un vecteur de taille. Les tailles négatives deviennent 0.
/ classname: classe du résultat : une classe numérique, #strong['logical'];, #strong['char'];, #strong['string']; ou #strong['cell'];.
/ p: prototype donné avec #strong['like']; : le résultat a sa classe, sa complexité et son emplacement gpuArray.
/ FillValue: valeur de chaque élément. Par défaut : 0, #strong[false];, #strong[char(0)];, une chaîne manquante ou une cellule vide.

== Argument de sortie

/ A: le nouveau tableau.

== Description

#strong[A \= createArray(sz)]; renvoie un tableau de zéros de taille #strong[sz];.

 La classe vient de #strong[classname];, du prototype donné avec #strong['like'];, ou sinon de #strong[FillValue];. Quand une classe est donnée, #strong[FillValue]; y est converti, avec saturation pour les classes entières.


== Exemple

``````matlab
createArray(2, 3)
createArray(1, 3, 'int8', 'FillValue', 300)
createArray(1, 2, 'FillValue', "x")
``````


== Voir aussi

#nlink(<constructors_functions:zeros>)[zeros];, #nlink(<constructors_functions:ones>)[ones];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
