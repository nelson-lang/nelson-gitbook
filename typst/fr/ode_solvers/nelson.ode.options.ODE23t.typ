#import "nelson_help.typ": *

= nelson.ode.options.ODE23t <ode_solvers:nelson.ode.options.ODE23t>

Objet d'options pour le solveur ode23t.

== Syntaxe

- #raw("options = nelson.ode.options.ODE23t()");
- #raw("options = nelson.ode.options.ODE23t(nom, valeur)");

== Description

#strong[nelson.ode.options.ODE23t]; crée une classe d'options compatible pour la valeur de solveur #strong['ode23t']; utilisée par le workflow objet #strong[ode];.

 

#table(
  columns: 3,
  [Groupe d'options], [Noms], [Rôle], 
  [Pas], [#strong[InitialStep];, #strong[MaxStep];, #strong[MinStep];], [Borne la sélection adaptative du pas.], 
  [Contrôle d'erreur], [#strong[NormControl];], [Bascule entre un contrôle d'erreur par composante et par norme.], 
  [Évaluation], [#strong[Vectorization];], [Déclare que la fonction EDO accepte des matrices d'états.], 
  [Sortie], [#strong[OutputFcn];, #strong[OutputSelection];], [Choisit les callbacks de sortie et les composantes retournées.], 
)
 La valeur de solveur #strong['ode23t']; utilise une implémentation de la règle des trapezes, adaptée aux problèmes moderement raides quand une solution sans amortissement numérique est souhaitée.

 Les propriétés prises en charge sont #strong[InitialStep];, #strong[MaxStep];, #strong[MinStep];, #strong[NormControl];, #strong[OutputFcn];, #strong[OutputSelection]; et #strong[Vectorization];. #strong[InitialStep];, #strong[MaxStep]; et #strong[MinStep]; sont des scalaires positifs bornant le pas adaptatif ; leur valeur par défaut est vide, ce qui laisse le solveur les choisir automatiquement. #strong[NormControl]; accepte #strong['on']; ou #strong['off']; (par défaut #strong['off'];) et active un contrôle d'erreur base sur la norme de la solution au lieu d'un contrôlé par composante. #strong[Vectorization]; accepte #strong['on']; ou #strong['off']; (par défaut #strong['off'];) et déclare que la fonction EDO peut évaluer plusieurs colonnes d'états à la fois. #strong[OutputFcn]; est un handle de fonction appelé sur chaque point de sortie (par défaut vide). #strong[OutputSelection]; est un vecteur d'indices sélectionnant les composantes de la solution transmises à la fonction de sortie (par défaut vide, toutes les composantes). La valeur #strong[Refine]; par défaut pour ce solveur est 1.


== Exemple

Créer un problème moderement raide résolu avec les options ode23t.

``````matlab
options = nelson.ode.options.ODE23t('MaxStep', 0.1);
problem = ode('ODEFcn', @(t,y) -20 * y, 'InitialValue', 1, ...
  'SolverOptions', options);
result = solve(problem, 0, 1)
``````


== Voir aussi

#nlink(<ode_solvers:ode>)[ode];, #nlink(<ode_solvers:ode23t>)[ode23t];, #nlink(<ode_solvers:nelson.ode.options.ODE23tb>)[nelson.ode.options.ODE23tb];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
