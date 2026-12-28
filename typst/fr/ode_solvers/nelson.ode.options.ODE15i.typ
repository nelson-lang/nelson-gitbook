#import "nelson_help.typ": *

= nelson.ode.options.ODE15i <ode_solvers:nelson.ode.options.ODE15i>

Objet d'options pour le solveur ode15i.

== Syntaxe

- #raw("options = nelson.ode.options.ODE15i()");
- #raw("options = nelson.ode.options.ODE15i(nom, valeur)");

== Description

#strong[nelson.ode.options.ODE15i]; crée une classe d'options compatible pour la valeur de solveur #strong['ode15i']; utilisée par le workflow objet #strong[ode];.

 

#table(
  columns: 3,
  [Groupe d'options], [Noms], [Rôle], 
  [Pas], [#strong[InitialStep];, #strong[MaxStep];, #strong[MinStep];], [Borne la sélection adaptative du pas.], 
  [Contrôle d'erreur], [#strong[NormControl];], [Bascule entre un contrôle d'erreur par composante et par norme.], 
  [Méthode], [#strong[MaxOrder];], [Borne l'ordre des formules de différentiation rétrograde.], 
  [Conditions initiales], [#strong[ComputeConsistentInitialConditions];], [Demande des #strong[y0]; et #strong[yp0]; cohérents avant l'intégration.], 
  [Évaluation], [#strong[Vectorization];], [Déclare la vectorisation de la fonction résiduelle par rapport à #strong[y]; et #strong[yp];.], 
  [Sortie], [#strong[OutputFcn];, #strong[OutputSelection];], [Choisit les callbacks de sortie et les composantes retournées.], 
)
 La valeur de solveur #strong['ode15i']; utilise une méthode implicite d'ordre variable pour les problèmes résiduels totalement implicites #strong[F(t,y,yp)\=0];, y compris les équations algébro-différentielles raides.

 Les propriétés prises en charge sont #strong[InitialStep];, #strong[MaxStep];, #strong[MinStep];, #strong[NormControl];, #strong[OutputFcn];, #strong[OutputSelection];, #strong[Vectorization];, #strong[MaxOrder]; et #strong[ComputeConsistentInitialConditions];. #strong[InitialStep];, #strong[MaxStep]; et #strong[MinStep]; sont des scalaires positifs bornant le pas adaptatif ; leur valeur par défaut est vide, ce qui laisse le solveur les choisir automatiquement. #strong[NormControl]; accepte #strong['on']; ou #strong['off']; (par défaut #strong['off'];) et active un contrôle d'erreur base sur la norme de la solution au lieu d'un contrôlé par composante. #strong[Vectorization]; est un tableau de cellules a deux éléments tel que {#strong['off'];, #strong['off'];} (la valeur par défaut) déclarant la vectorisation de la fonction résiduelle par rapport à #strong[y]; et #strong[yp]; ; une seule valeur #strong['on']; ou #strong['off']; s'applique aux deux arguments. #strong[MaxOrder]; est un entier entre 1 et 5 (par défaut 5) bornant l'ordre des formules. #strong[ComputeConsistentInitialConditions]; est un scalaire logique (par défaut #strong[true];) ; quand il est activé, le solveur ajuste la valeur initiale et la pente initiale pour que le résidu soit cohérent à l'instant initial. #strong[OutputFcn]; est un handle de fonction appelé sur chaque point de sortie (par défaut vide). #strong[OutputSelection]; est un vecteur d'indices sélectionnant les composantes de la solution transmises à la fonction de sortie (par défaut vide, toutes les composantes). La valeur #strong[Refine]; par défaut pour ce solveur est 1.


== Exemple

Créer un problème résiduel totalement implicite résolu avec les options ode15i.

``````matlab
options = nelson.ode.options.ODE15i('MaxOrder', 4);
problem = ode('EquationType', 'fullyimplicit', ...
  'ODEFcn', @(t,y,yp) yp + y, ...
  'InitialValue', 1, ...
  'InitialSlope', -1, ...
  'SolverOptions', options);
result = solve(problem, 0, 1)
``````


== Voir aussi

#nlink(<ode_solvers:ode>)[ode];, #nlink(<ode_solvers:ode15i>)[ode15i];, #nlink(<ode_solvers:nelson.ode.options.ODE15s>)[nelson.ode.options.ODE15s];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
