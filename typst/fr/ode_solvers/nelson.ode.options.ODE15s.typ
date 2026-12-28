#import "nelson_help.typ": *

= nelson.ode.options.ODE15s <ode_solvers:nelson.ode.options.ODE15s>

Objet d'options pour le solveur ode15s.

== Syntaxe

- #raw("options = nelson.ode.options.ODE15s()");
- #raw("options = nelson.ode.options.ODE15s(nom, valeur)");

== Description

#strong[nelson.ode.options.ODE15s]; crée une classe d'options compatible pour la valeur de solveur #strong['ode15s']; utilisée par le workflow objet #strong[ode];.

 

#table(
  columns: 3,
  [Groupe d'options], [Noms], [Rôle], 
  [Pas], [#strong[InitialStep];, #strong[MaxStep];, #strong[MinStep];], [Borne la sélection adaptative du pas.], 
  [Contrôle d'erreur], [#strong[NormControl];], [Bascule entre un contrôle d'erreur par composante et par norme.], 
  [Méthode], [#strong[BDF];, #strong[MaxOrder];], [Sélectionne les formules de différentiation rétrograde et borne l'ordre de la méthode.], 
  [Évaluation], [#strong[Vectorization];], [Déclare que la fonction EDO accepte des matrices d'états.], 
  [Sortie], [#strong[OutputFcn];, #strong[OutputSelection];], [Choisit les callbacks de sortie et les composantes retournées.], 
)
 La valeur de solveur #strong['ode15s']; utilise une méthode multipas implicite pour les problèmes raides et les équations algébro-différentielles avec matrice de masse.

 Les propriétés prises en charge sont #strong[InitialStep];, #strong[MaxStep];, #strong[MinStep];, #strong[NormControl];, #strong[OutputFcn];, #strong[OutputSelection];, #strong[Vectorization];, #strong[BDF]; et #strong[MaxOrder];. #strong[InitialStep];, #strong[MaxStep]; et #strong[MinStep]; sont des scalaires positifs bornant le pas adaptatif ; leur valeur par défaut est vide, ce qui laisse le solveur les choisir automatiquement. #strong[NormControl]; accepte #strong['on']; ou #strong['off']; (par défaut #strong['off'];) et active un contrôle d'erreur base sur la norme de la solution au lieu d'un contrôlé par composante. #strong[Vectorization]; accepte #strong['on']; ou #strong['off']; (par défaut #strong['off'];) et déclare que la fonction EDO peut évaluer plusieurs colonnes d'états à la fois. #strong[BDF]; accepte #strong['on']; ou #strong['off']; (par défaut #strong['off'];) et sélectionne les formules de différentiation rétrograde au lieu des formules de différentiation numérique par défaut. #strong[MaxOrder]; est un entier entre 1 et 5 (par défaut 5) bornant l'ordre des formules. #strong[OutputFcn]; est un handle de fonction appelé sur chaque point de sortie (par défaut vide). #strong[OutputSelection]; est un vecteur d'indices sélectionnant les composantes de la solution transmises à la fonction de sortie (par défaut vide, toutes les composantes). La valeur #strong[Refine]; par défaut pour ce solveur est 1.


== Exemple

Créer un problème raide résolu avec les options ode15s.

``````matlab
options = nelson.ode.options.ODE15s('BDF', 'on', 'MaxOrder', 4);
problem = ode('ODEFcn', @(t,y) -1000 * (y - cos(t)), 'InitialValue', 0, ...
  'SolverOptions', options);
result = solve(problem, 0, 1)
``````


== Voir aussi

#nlink(<ode_solvers:ode>)[ode];, #nlink(<ode_solvers:ode15s>)[ode15s];, #nlink(<ode_solvers:nelson.ode.options.ODE23s>)[nelson.ode.options.ODE23s];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
