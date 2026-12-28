#import "nelson_help.typ": *

= rand <random:rand>

Nombre aléatoire.

== Syntaxe

- #raw("M = rand");
- #raw("M = rand(n)");
- #raw("M = rand(x1, x2, ... , xN)");
- #raw("M = rand(sz)");
- #raw("M = rand(x1, x2, ... , xN, classname)");
- #raw("M = rand(x1, x2, ... , xN, 'like', var)");

== Argument d'entrée

/ n: une variable : une matrice n-par-n sera générée.
/ x1, x2, ... , xN: valeurs x1-par-...-par-xN
/ classname: une chaîne : 'single' ou 'double'
/ var: une variable : single ou double

== Argument de sortie

/ M: une matrice de nombres aléatoires.

== Description

#strong[rand]; renvoie une matrice dont les éléments sont distribués uniformément sur l'intervalle \[0, 1\].

 La graine (seed) peut être modifiée en utilisant #strong[rng];.

 Les concepteurs du Mersenne Twister considèrent 5489 comme graine par défaut. Nelson utilise 5489 comme graine par défaut.

 rand('state', k), rand('seed', k) et rand('twister', k) sont acceptés pour les anciens codes. Chaque option choisit un générateur différent, avec sa propre suite de nombres. s \= rand('state') renvoie l'état de ce générateur sans le choisir et rand('state', s) le restaure. Les autres options fonctionnent de la même manière.

 Dès que l'une de ces syntaxes, ou celle de randn, est utilisée, rand et randn ont des états séparés : régler ou utiliser l'une ne change pas l'autre. randi et randperm utilisent l'état de rand. s \= rng et rng(s) sauvegardent et restaurent les deux états. rng('default') ou rng(seed, generator) revient au générateur commun à toutes ces fonctions et rng(seed) échoue jusque-là. Utilisez rng dans un nouveau code.


== Bibliographie

M. Matsumoto et T. Nishimura, Mersenne Twister: A 623-dimensionally equidistributed uniform pseudorandom number generator, ACM Trans. on Modeling and Computer Simulation Vol. 8, No. 1, pp. 3–30, January 1998

== Exemples

``````matlab
rng('default');
rand
rng('default');
rand

``````

``````matlab
rng('default');
rand(6)

``````

``````matlab
rng('default');
rand(3, 2, 3)

``````

``````matlab
rng('default');
rand(3, 2, 'single')

``````

``````matlab
rng('default');
v = single([3, 3]);
rand(3, 2, 'like', v)

``````


== Voir aussi

#nlink(<random:rng>)[rng];, #nlink(<random:randn>)[randn];, #nlink(<constructors_functions:eye>)[eye];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET
