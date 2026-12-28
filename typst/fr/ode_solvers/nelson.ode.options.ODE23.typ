#import "nelson_help.typ": *

= nelson.ode.options.ODE23 <ode_solvers:nelson.ode.options.ODE23>

Objet d'options pour le solveur ode23.

== Syntaxe

- #raw("options = nelson.ode.options.ODE23()");
- #raw("options = nelson.ode.options.ODE23(nom, valeur)");

== Description

#strong[nelson.ode.options.ODE23]; crée une classe d'options compatible pour la valeur de solveur #strong['ode23']; utilisée par le workflow objet #strong[ode];.

 

#table(
  columns: 3,
  [Groupe d'options], [Noms], [Rôle], 
  [Pas], [#strong[InitialStep];, #strong[MaxStep];, #strong[MinStep];], [Borne la sélection adaptative du pas.], 
  [Contrôle d'erreur], [#strong[NormControl];], [Bascule entre un contrôle d'erreur par composante et par norme.], 
  [Sortie], [#strong[OutputFcn];, #strong[OutputSelection];], [Choisit les callbacks de sortie et les composantes retournées.], 
)
 La valeur de solveur #strong['ode23']; utilise une paire Runge-Kutta explicite (2,3) adaptée aux solutions moderement précises des problèmes non raides et aux problèmes légèrement raides.

 Les propriétés prises en charge sont #strong[InitialStep];, #strong[MaxStep];, #strong[MinStep];, #strong[NormControl];, #strong[OutputFcn]; et #strong[OutputSelection];. #strong[InitialStep];, #strong[MaxStep]; et #strong[MinStep]; sont des scalaires positifs bornant le pas adaptatif ; leur valeur par défaut est vide, ce qui laisse le solveur les choisir automatiquement. #strong[NormControl]; accepte #strong['on']; ou #strong['off']; (par défaut #strong['off'];) et active un contrôle d'erreur base sur la norme de la solution au lieu d'un contrôlé par composante. #strong[OutputFcn]; est un handle de fonction appelé sur chaque point de sortie (par défaut vide). #strong[OutputSelection]; est un vecteur d'indices sélectionnant les composantes de la solution transmises à la fonction de sortie (par défaut vide, toutes les composantes). La valeur #strong[Refine]; par défaut pour ce solveur est 1.


== Exemple

Créer un problème non raide résolu avec les options ode23.

``````matlab
options = nelson.ode.options.ODE23('MaxStep', 0.1);
problem = ode('ODEFcn', @(t,y) -y, 'InitialValue', 1, ...
  'SolverOptions', options);
result = solve(problem, 0, 1)
``````


== Voir aussi

#nlink(<ode_solvers:ode>)[ode];, #nlink(<ode_solvers:ode23>)[ode23];, #nlink(<ode_solvers:nelson.ode.options.ODE45>)[nelson.ode.options.ODE45];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
