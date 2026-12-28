#import "nelson_help.typ": *

= set\_param <nflow_engine:set_param>

Définit atomiquement des paramètres de modèle ou de bloc.

== Syntaxe

- #raw("set_param(object, name, value, ...)");

== Argument d'entrée

/ args: see the syntaxes above.

== Argument de sortie

/ varargout: see the syntaxes above.

== Description

#strong[set\_param]; définit atomiquement des paramètres de modèle ou de bloc : chaque nom est vérifié avant toute modification.

 #strong[Paramètres de modèle.]; #strong[Name];, #strong[StartTime];, #strong[StopTime];, #strong[SampleTime];, #strong[AutoRoute];, #strong[Locked];, #strong[ScreenColor];, #strong[Variables];, et la configuration du solveur ci-dessous. #strong[Dirty]; et #strong[FileName]; sont en lecture seule.

 #strong[Configuration du solveur]; (noms du standard de fait, enregistrés dans le fichier du modèle sous la clé camelCase entre crochets) :

 

- #strong[Solver]; \[#strong[solver];\] : le nom du solveur, voir le tableau ci-dessous. Un nom inconnu est une erreur qui liste les noms acceptés ; #strong['']; retire le champ (solveur par défaut).
- #strong[SolverType]; (non enregistré) : #strong['Fixed-step']; ou #strong['Variable-step'];, déduit de #strong[Solver];. Donner le type du solveur courant ne change rien ; donner l'autre type choisit son solveur par défaut (#strong['auto']; pour Fixed-step, #strong['ode45']; pour Variable-step), qu'une paire #strong[Solver]; suivante précise.
- #strong[FixedStep]; \[#strong[sampleTime];\] : le pas de base d'une simulation à pas fixe, la même valeur que #strong[SampleTime];. C'est aussi l'intervalle de sortie d'une simulation à pas variable.
- #strong[RelTol]; \[#strong[relTol];\], #strong[AbsTol]; \[#strong[absTol];\] : les tolérances d'un solveur à pas variable (1e-6 et 1e-8 par défaut).
- #strong[MaxStep]; \[#strong[maxStep];\] : le plus grand pas d'un solveur à pas variable, 0 pour aucune limite.
- #strong[MinStep]; \[#strong[minStep];\] : le plus petit pas d'un solveur à pas variable, 0 pour la valeur par défaut du solveur. Quand le contrôle d'erreur exige un pas plus petit, la simulation s'arrête sur une erreur.
- #strong[InitialStep]; \[#strong[initialStep];\] : le premier pas essayé par un solveur à pas variable, 0 pour la valeur par défaut du solveur.
- #strong[ZeroCrossControl]; \[#strong[zeroCrossControl];\] : #strong['UseLocalSettings']; (par défaut) ou #strong['EnableAll']; localisent chaque passage par zéro entre deux pas (les blocs NFlow n'ont pas de réglage local, les deux se comportent donc de la même façon) ; #strong['DisableAll']; détecte seulement un passage au pas majeur suivant, où l'événement se déclenche.
- #strong[MaxOrder]; \[#strong[maxOrder];\] : un entier de 1 à 5 (5 par défaut), l'ordre maximal des solveurs raides multipas (#strong[variableStiff]; \/ #strong[cvodesBdf];, #strong[ode15s];) et du solveur DAE.
- #strong[SolverJacobianMethodControl]; \[#strong[solverJacobianMethodControl];\] : #strong['auto']; (par défaut), #strong['SparsePerturbation']; ou #strong['FullPerturbation'];, le jacobien des solveurs implicites (#strong[ode1be];, #strong[ode23s];, #strong[ode23t];, #strong[ode23tb];, #strong[variableStiff];). 'SparsePerturbation' détecte une fois la structure creuse et perturbe ensemble des groupes d'états indépendants (moins d'évaluations du modèle sur un grand modèle creux) ; 'FullPerturbation' perturbe un état à la fois. 'auto' est la perturbation complète.
- #strong[MaxConsecutiveZCs]; \[#strong[maxConsecutiveZCs];\] (1000 par défaut), #strong[ConsecutiveZCsStepRelTol]; \[#strong[consecutiveZCsStepRelTol];\] (128 eps par défaut) et #strong[MaxConsecutiveZCsMsg]; \[#strong[maxConsecutiveZCsMsg];\] (#strong['error']; par défaut, #strong['warning']; ou #strong['none'];) : des passages localisés à moins de ConsecutiveZCsStepRelTol \* max(1, |t|) les uns des autres forment une même suite (un modèle qui oscille). Quand la suite atteint MaxConsecutiveZCs, 'error' arrête la simulation ; 'warning' le signale une fois (#strong[consecutiveZeroCrossings];) et 'none' ne dit rien : dans les deux cas, la localisation est suspendue jusqu'au prochain instant de sortie et le solveur intègre à travers.
- #strong[MaxConsecutiveMinStep]; \[#strong[maxConsecutiveMinStep];\] : un entier ≥ 1 (1 par défaut), le nombre de pas consécutifs à #strong[MinStep]; qui manquent encore la tolérance avant l'arrêt de la simulation. Avec 1, le premier arrête la simulation.
- #strong[EnableFixedStepZeroCrossing]; \[#strong[enableFixedStepZeroCrossing];\] : #strong['on']; (par défaut) ou #strong['off'];. 'on' localise les passages par zéro à l'intérieur d'un pas fixe (ode1 à ode8, ode1be) ; 'off' les détecte seulement au pas, comme 'DisableAll'.
- #strong[OutputOption]; \[#strong[outputOption];\] : #strong['SpecifiedOutputTimes']; (par défaut), #strong['RefineOutputTimes']; ou #strong['AdditionalOutputTimes'];, avec #strong[OutputTimes]; \[#strong[outputTimes];\] (un vecteur d'instants, #strong['\[\]']; par défaut) et #strong[Refine]; \[#strong[refine];\] (un entier, 1 par défaut). Une simulation à pas variable produit une sortie à chaque FixedStep sans OutputTimes ; avec 'SpecifiedOutputTimes' et OutputTimes, à l'instant initial et aux OutputTimes seulement ; avec 'AdditionalOutputTimes', sur la grille FixedStep et aux OutputTimes ; 'RefineOutputTimes' ajoute Refine - 1 points interpolés dans chaque intervalle de sortie. Une simulation à pas fixe garde sa grille. Une valeur hors de ces bornes ou de ces choix est une erreur qui nomme le paramètre ; #strong['']; supprime la clé (valeur par défaut), que #strong[get\_param]; renvoie alors.

 La variable d'environnement #strong[NFLOW\_STANDARD\_SOLVER\_DEFAULTS\=1]; (un drapeau de développement) applique les valeurs par défaut du standard de fait : RelTol 1e-3 et MaxStep \= (StopTime - StartTime) \/ 50 pour les solveurs à pas variable, EnableFixedStepZeroCrossing 'off', et le jacobien creux au-delà de 50 états quand SolverJacobianMethodControl vaut 'auto'. Une valeur enregistrée dans le modèle est conservée.

 Les solveurs à pas fixe ne lisent que #strong[FixedStep]; ; #strong[RelTol];, #strong[AbsTol];, #strong[MaxStep];, #strong[MinStep]; et #strong[InitialStep]; concernent les solveurs à pas variable.

 #strong[Noms de solveurs.]; Les noms NFlow désignent leur propre implémentation. Les noms du standard de fait sont acceptés : ceux que NFlow implémente s'exécutent tels quels, les autres exécutent le solveur NFlow le plus proche. Une substitution n'est jamais silencieuse : #strong[sim]; émet un avertissement #strong[Nelson:nflow\_engine:solverSubstituted];, l'éditeur la liste dans ses diagnostics et la génération de code signale un avertissement #strong[solverSubstituted];. Le nom est enregistré tel qu'il est écrit : un modèle conserve son nom du standard de fait.

 

#table(
  columns: 3,
  [Nom du solveur], [Type], [Exécuté par], 
  [discrete, FixedStepDiscrete, auto (ou absent)], [Fixed-step], [la boucle à pas fixe par défaut], 
  [ode1], [Fixed-step], [Euler explicite (ordre 1)], 
  [ode2], [Fixed-step], [Heun (ordre 2)], 
  [ode3], [Fixed-step], [Bogacki-Shampine (ordre 3)], 
  [ode4], [Fixed-step], [Runge-Kutta classique (ordre 4)], 
  [ode5], [Fixed-step], [Dormand-Prince (ordre 5)], 
  [ode8], [Fixed-step], [Dormand-Prince RK8(7)13M (ordre 8)], 
  [ode1be], [Fixed-step], [Euler implicite (ordre 1), itération de Newton avec un jacobien par différences finies], 
  [ode23], [Variable-step], [Bogacki-Shampine 3(2) avec contrôle d'erreur], 
  [ode45], [Variable-step], [Dormand-Prince 5(4) avec contrôle d'erreur], 
  [ode23s], [Variable-step], [Rosenbrock 2(3) (raide, à un pas)], 
  [ode23t], [Variable-step], [règle des trapèzes avec son interpolant libre (modérément raide)], 
  [ode23tb], [Variable-step], [TR-BDF2 (raide, à un pas)], 
  [VariableStepDiscrete], [Variable-step], [avance d'un instant d'échantillonnage des blocs discrets au suivant (aucun pas là où aucun bloc ne s'exécute)], 
  [variableNonstiff, cvodesAdams], [Variable-step], [méthode d'Adams-Moulton de CVODES], 
  [variableStiff, cvodesBdf], [Variable-step], [méthode BDF de CVODES], 
  [dae, idas], [Variable-step], [solveur DAE IDAS], 
  [ode113], [Variable-step], [#strong[substitué]; : cvodesAdams], 
  [ode15s], [Variable-step], [#strong[substitué]; : cvodesBdf], 
  [daessc], [Variable-step], [#strong[substitué]; : idas], 
  [ode14x], [Fixed-step], [#strong[substitué]; : ode1be], 
)
 La #strong[génération de code]; implémente la boucle à pas fixe, #strong[ode1]; à #strong[ode5];, #strong[ode8];, #strong[ode1be]; (itération de Newton intégrée), #strong[ode23]; et #strong[ode45];, avec les pas de la simulation. Elle refuse #strong[ode23s];, #strong[ode23t]; et #strong[ode23tb]; (pas de traduction) ainsi que les solveurs CVODES \/ IDAS par une erreur explicite, jamais par un autre schéma.


== Exemples

``````matlab
new_system('demo');
add_block('nflow/source/Sin', 'demo/Sine');
add_block('nflow/math/Gain', 'demo/Gain', 'Gain', 2);
add_line('demo', 'Sine/1', 'Gain/1');
bdclose('demo');
``````

Configuration du solveur avec les noms du standard de fait

``````matlab
new_system('demo');
add_block('nflow/continuous/Integrator', 'demo/I', 'InitialCondition', 1);
add_block('nflow/math/Gain', 'demo/G', 'Gain', -1);
add_block('nflow/sink/ToWorkspace', 'demo/Out', 'VariableName', 'y', 'SaveFormat', 'Array');
add_line('demo', 'I/1', 'G/1');
add_line('demo', 'G/1', 'I/1');
add_line('demo', 'I/1', 'Out/1');
set_param('demo', 'Solver', 'ode23', 'StopTime', 1, 'FixedStep', 0.1, 'RelTol', 1e-8);
get_param('demo', 'SolverType')
out = sim('demo');
out.y(end) - exp(-1)
set_param('demo', 'Solver', 'ode15s'); % exécuté par cvodesBdf, avec un avertissement
out = sim('demo');
bdclose('demo');
``````


== Voir aussi

#nlink(<nflow_engine:nflow_build_model>)[nflow\_build\_model];, #nlink(<nflow_engine:nflow_model_format>)[nflow\_model\_format];, #nlink(<nflow_engine:new_system>)[new\_system];, #nlink(<nflow_engine:add_block>)[add\_block];, #nlink(<nflow_engine:add_line>)[add\_line];, #nlink(<nflow_engine:get_param>)[get\_param];, #nlink(<nflow_engine:save_system>)[save\_system];, #nlink(<nflow_engine:close_system>)[close\_system];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [1.1.0], [Noms de solveurs du standard de fait (ode2, ode3, ode5 et ode23 implémentés, les autres noms substitués avec un avertissement) ; paramètres de modèle SolverType, FixedStep, MinStep, InitialStep et ZeroCrossControl.],
  [1.2.0], [ode8, ode1be, ode23s, ode23t, ode23tb et VariableStepDiscrete implémentés (ode14x est exécuté par ode1be) ; paramètres de modèle MaxOrder, SolverJacobianMethodControl, MaxConsecutiveZCs, ConsecutiveZCsStepRelTol, MaxConsecutiveZCsMsg, MaxConsecutiveMinStep, EnableFixedStepZeroCrossing, OutputOption, OutputTimes et Refine.],
)

// Auteur: Allan CORNET
