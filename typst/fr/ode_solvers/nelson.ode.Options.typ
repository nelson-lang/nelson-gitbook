#import "nelson_help.typ": *

= nelson.ode.Options <ode_solvers:nelson.ode.Options>

Classe de base des classes d'options de solveur.

== Syntaxe

- #raw("options = nelson.ode.Options.makeSolverOptions(solveur)");
- #raw("options = nelson.ode.Options.makeSolverOptions(solveur, nom, valeur)");
- #raw("tf = isDefault(options)");
- #raw("s = struct(options)");

== Description

#strong[nelson.ode.Options]; est la classe de base de toutes les classes #strong[nelson.ode.options.\*]; utilisées par la propriété #strong[SolverOptions]; du workflow objet #strong[ode];. Elle n'est pas destinée à être instanciée directement ; utilisez une de ses sous-classes ou la méthode statique de fabrique #strong[makeSolverOptions];.

 

#table(
  columns: 3,
  [Membre], [Nature], [Rôle], 
  [#strong[makeSolverOptions];], [méthode statique], [Crée la sous-classe d'options correspondant a un nom de solveur.], 
  [#strong[isDefault];], [méthode], [Retourne vrai lorsque chaque option publique garde sa valeur par défaut.], 
  [#strong[struct];], [méthode], [Convertit l'objet d'options en une structure d'options.], 
  [#strong[Refine];], [propriété cachée], [Facteur de raffinement de sortie, un scalaire entier positif (par défaut vide, c'est-a-dire la valeur par défaut du solveur).], 
  [#strong[ID];], [propriété cachée], [Identifiant du solveur stocke dans la structure d'options (par défaut #strong['ode45'];).], 
  [#strong[DefaultRefine];], [propriété cachée], [Facteur de raffinement utilise lorsque #strong[Refine]; est vide (par défaut 1).], 
)
 #strong[makeSolverOptions(solveur, nom, valeur, ...)]; retourne une instance de la sous-classe d'options correspondant a #strong[solveur]; et transmet les paires nom-valeur a son constructeur. Les noms de solveur acceptés sont #strong['ode45'];, #strong['ode23'];, #strong['ode78'];, #strong['ode89'];, #strong['ode113'];, #strong['ode15s'];, #strong['ode23s'];, #strong['ode23t'];, #strong['ode23tb'];, #strong['ode15i'];, #strong['autoswitch'];, #strong['cvodesnonstiff'];, #strong['cvodesstiff']; et #strong['idas'];. Tout autre nom déclenche une erreur. #strong['autoswitch']; et #strong['cvodesnonstiff']; correspondent tous deux a #strong[nelson.ode.options.CVODESNonstiff];.

 #strong[isDefault(options)]; retourne vrai lorsque toutes les propriétés publiques de l'objet d'options conservent leurs valeurs par défaut.

 #strong[struct(options)]; retourne une structure d'options avec les mêmes noms de champs que #strong[odeset];, remplie à partir des propriétés publiques de l'objet d'options, plus le champ #strong[ID]; et la valeur #strong[Refine]; résolue.


== Exemple

Créer des options de solveur avec la méthode de fabrique et les inspecter.

``````matlab
options = nelson.ode.Options.makeSolverOptions('ode15s', 'MaxStep', 0.5);
class(options)
isDefault(options)
s = struct(options);
s.ID
s.MaxStep
``````


== Voir aussi

#nlink(<ode_solvers:ode>)[ode];, #nlink(<ode_solvers:nelson.ode.options.ODE45>)[nelson.ode.options.ODE45];, #nlink(<ode_solvers:nelson.ode.options.ODE15s>)[nelson.ode.options.ODE15s];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
