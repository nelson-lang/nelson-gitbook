# set\_param

Définit atomiquement des paramètres de modèle ou de bloc.

## 📝 Syntaxe

- set\_param(object, name, value, ...)

## 📥 Argument d'entrée

- args - see the syntaxes above.

## 📤 Argument de sortie

- varargout - see the syntaxes above.

## 📄 Description


<b>set\_param</b> définit atomiquement des paramètres de modèle ou de bloc : chaque nom est vérifié avant toute modification. 

<b>Paramètres de modèle.</b> <b>Name</b>, <b>StartTime</b>, <b>StopTime</b>, <b>SampleTime</b>, <b>AutoRoute</b>, <b>Locked</b>, <b>ScreenColor</b>, <b>Variables</b>, et la configuration du solveur ci-dessous. <b>Dirty</b> et <b>FileName</b> sont en lecture seule. 

<b>Configuration du solveur</b> (noms du standard de fait, enregistrés dans le fichier du modèle sous la clé camelCase entre crochets) : 

- <b>Solver</b> [<b>solver</b>] : le nom du solveur, voir le tableau ci-dessous. Un nom inconnu est une erreur qui liste les noms acceptés ; <b>''</b> retire le champ (solveur par défaut). 
- <b>SolverType</b> (non enregistré) : <b>'Fixed-step'</b> ou <b>'Variable-step'</b>, déduit de <b>Solver</b>. Donner le type du solveur courant ne change rien ; donner l'autre type choisit son solveur par défaut (<b>'auto'</b> pour Fixed-step, <b>'ode45'</b> pour Variable-step), qu'une paire <b>Solver</b> suivante précise. 
- <b>FixedStep</b> [<b>sampleTime</b>] : le pas de base d'une simulation à pas fixe, la même valeur que <b>SampleTime</b>. C'est aussi l'intervalle de sortie d'une simulation à pas variable. 
- <b>RelTol</b> [<b>relTol</b>], <b>AbsTol</b> [<b>absTol</b>] : les tolérances d'un solveur à pas variable (1e-6 et 1e-8 par défaut). 
- <b>MaxStep</b> [<b>maxStep</b>] : le plus grand pas d'un solveur à pas variable, 0 pour aucune limite. 
- <b>MinStep</b> [<b>minStep</b>] : le plus petit pas d'un solveur à pas variable, 0 pour la valeur par défaut du solveur. Quand le contrôle d'erreur exige un pas plus petit, la simulation s'arrête sur une erreur. 
- <b>InitialStep</b> [<b>initialStep</b>] : le premier pas essayé par un solveur à pas variable, 0 pour la valeur par défaut du solveur. 
- <b>ZeroCrossControl</b> [<b>zeroCrossControl</b>] : <b>'UseLocalSettings'</b> (par défaut) ou <b>'EnableAll'</b> localisent chaque passage par zéro entre deux pas (les blocs NFlow n'ont pas de réglage local, les deux se comportent donc de la même façon) ; <b>'DisableAll'</b> détecte seulement un passage au pas majeur suivant, où l'événement se déclenche. 
- <b>MaxOrder</b> [<b>maxOrder</b>] : un entier de 1 à 5 (5 par défaut), l'ordre maximal des solveurs raides multipas (<b>variableStiff</b> / <b>cvodesBdf</b>, <b>ode15s</b>) et du solveur DAE. 
- <b>SolverJacobianMethodControl</b> [<b>solverJacobianMethodControl</b>] : <b>'auto'</b> (par défaut), <b>'SparsePerturbation'</b> ou <b>'FullPerturbation'</b>, le jacobien des solveurs implicites (<b>ode1be</b>, <b>ode23s</b>, <b>ode23t</b>, <b>ode23tb</b>, <b>variableStiff</b>). 'SparsePerturbation' détecte une fois la structure creuse et perturbe ensemble des groupes d'états indépendants (moins d'évaluations du modèle sur un grand modèle creux) ; 'FullPerturbation' perturbe un état à la fois. 'auto' est la perturbation complète. 
- <b>MaxConsecutiveZCs</b> [<b>maxConsecutiveZCs</b>] (1000 par défaut), <b>ConsecutiveZCsStepRelTol</b> [<b>consecutiveZCsStepRelTol</b>] (128 eps par défaut) et <b>MaxConsecutiveZCsMsg</b> [<b>maxConsecutiveZCsMsg</b>] (<b>'error'</b> par défaut, <b>'warning'</b> ou <b>'none'</b>) : des passages localisés à moins de ConsecutiveZCsStepRelTol \* max(1, \|t\|) les uns des autres forment une même suite (un modèle qui oscille). Quand la suite atteint MaxConsecutiveZCs, 'error' arrête la simulation ; 'warning' le signale une fois (<b>consecutiveZeroCrossings</b>) et 'none' ne dit rien : dans les deux cas, la localisation est suspendue jusqu'au prochain instant de sortie et le solveur intègre à travers. 
- <b>MaxConsecutiveMinStep</b> [<b>maxConsecutiveMinStep</b>] : un entier ≥ 1 (1 par défaut), le nombre de pas consécutifs à <b>MinStep</b> qui manquent encore la tolérance avant l'arrêt de la simulation. Avec 1, le premier arrête la simulation. 
- <b>EnableFixedStepZeroCrossing</b> [<b>enableFixedStepZeroCrossing</b>] : <b>'on'</b> (par défaut) ou <b>'off'</b>. 'on' localise les passages par zéro à l'intérieur d'un pas fixe (ode1 à ode8, ode1be) ; 'off' les détecte seulement au pas, comme 'DisableAll'. 
- <b>OutputOption</b> [<b>outputOption</b>] : <b>'SpecifiedOutputTimes'</b> (par défaut), <b>'RefineOutputTimes'</b> ou <b>'AdditionalOutputTimes'</b>, avec <b>OutputTimes</b> [<b>outputTimes</b>] (un vecteur d'instants, <b>'[]'</b> par défaut) et <b>Refine</b> [<b>refine</b>] (un entier, 1 par défaut). Une simulation à pas variable produit une sortie à chaque FixedStep sans OutputTimes ; avec 'SpecifiedOutputTimes' et OutputTimes, à l'instant initial et aux OutputTimes seulement ; avec 'AdditionalOutputTimes', sur la grille FixedStep et aux OutputTimes ; 'RefineOutputTimes' ajoute Refine - 1 points interpolés dans chaque intervalle de sortie. Une simulation à pas fixe garde sa grille. 

Une valeur hors de ces bornes ou de ces choix est une erreur qui nomme le paramètre ; <b>''</b> supprime la clé (valeur par défaut), que <b>get\_param</b> renvoie alors. 

La variable d'environnement <b>NFLOW\_STANDARD\_SOLVER\_DEFAULTS=1</b> (un drapeau de développement) applique les valeurs par défaut du standard de fait : RelTol 1e-3 et MaxStep = (StopTime - StartTime) / 50 pour les solveurs à pas variable, EnableFixedStepZeroCrossing 'off', et le jacobien creux au-delà de 50 états quand SolverJacobianMethodControl vaut 'auto'. Une valeur enregistrée dans le modèle est conservée. 

Les solveurs à pas fixe ne lisent que <b>FixedStep</b> ; <b>RelTol</b>, <b>AbsTol</b>, <b>MaxStep</b>, <b>MinStep</b> et <b>InitialStep</b> concernent les solveurs à pas variable. 

<b>Noms de solveurs.</b> Les noms NFlow désignent leur propre implémentation. Les noms du standard de fait sont acceptés : ceux que NFlow implémente s'exécutent tels quels, les autres exécutent le solveur NFlow le plus proche. Une substitution n'est jamais silencieuse : <b>sim</b> émet un avertissement <b>Nelson:nflow\_engine:solverSubstituted</b>, l'éditeur la liste dans ses diagnostics et la génération de code signale un avertissement <b>solverSubstituted</b>. Le nom est enregistré tel qu'il est écrit : un modèle conserve son nom du standard de fait. 

| Nom du solveur | Type | Exécuté par | 
| --- | --- | --- | 
| discrete, FixedStepDiscrete, auto (ou absent) | Fixed-step | la boucle à pas fixe par défaut | 
| ode1 | Fixed-step | Euler explicite (ordre 1) | 
| ode2 | Fixed-step | Heun (ordre 2) | 
| ode3 | Fixed-step | Bogacki-Shampine (ordre 3) | 
| ode4 | Fixed-step | Runge-Kutta classique (ordre 4) | 
| ode5 | Fixed-step | Dormand-Prince (ordre 5) | 
| ode8 | Fixed-step | Dormand-Prince RK8(7)13M (ordre 8) | 
| ode1be | Fixed-step | Euler implicite (ordre 1), itération de Newton avec un jacobien par différences finies | 
| ode23 | Variable-step | Bogacki-Shampine 3(2) avec contrôle d'erreur | 
| ode45 | Variable-step | Dormand-Prince 5(4) avec contrôle d'erreur | 
| ode23s | Variable-step | Rosenbrock 2(3) (raide, à un pas) | 
| ode23t | Variable-step | règle des trapèzes avec son interpolant libre (modérément raide) | 
| ode23tb | Variable-step | TR-BDF2 (raide, à un pas) | 
| VariableStepDiscrete | Variable-step | avance d'un instant d'échantillonnage des blocs discrets au suivant (aucun pas là où aucun bloc ne s'exécute) | 
| variableNonstiff, cvodesAdams | Variable-step | méthode d'Adams-Moulton de CVODES | 
| variableStiff, cvodesBdf | Variable-step | méthode BDF de CVODES | 
| dae, idas | Variable-step | solveur DAE IDAS | 
| ode113 | Variable-step | **substitué** : cvodesAdams | 
| ode15s | Variable-step | **substitué** : cvodesBdf | 
| daessc | Variable-step | **substitué** : idas | 
| ode14x | Fixed-step | **substitué** : ode1be | 

 

La <b>génération de code</b> implémente la boucle à pas fixe, <b>ode1</b> à <b>ode5</b>, <b>ode8</b>, <b>ode1be</b> (itération de Newton intégrée), <b>ode23</b> et <b>ode45</b>, avec les pas de la simulation. Elle refuse <b>ode23s</b>, <b>ode23t</b> et <b>ode23tb</b> (pas de traduction) ainsi que les solveurs CVODES / IDAS par une erreur explicite, jamais par un autre schéma.

## 💡 Exemples



```matlab
new_system('demo');
add_block('nflow/source/Sin', 'demo/Sine');
add_block('nflow/math/Gain', 'demo/Gain', 'Gain', 2);
add_line('demo', 'Sine/1', 'Gain/1');
bdclose('demo');
```
Configuration du solveur avec les noms du standard de fait

```matlab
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
```


## 🔗 Voir aussi

[nflow_build_model](../nflow_engine/nflow_build_model.md), [nflow_model_format](../nflow_engine/nflow_model_format.md), [new_system](../nflow_engine/new_system.md), [add_block](../nflow_engine/add_block.md), [add_line](../nflow_engine/add_line.md), [get_param](../nflow_engine/get_param.md), [save_system](../nflow_engine/save_system.md), [close_system](../nflow_engine/close_system.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 1.1.0   | Noms de solveurs du standard de fait (ode2, ode3, ode5 et ode23 implémentés, les autres noms substitués avec un avertissement) ; paramètres de modèle SolverType, FixedStep, MinStep, InitialStep et ZeroCrossControl. |
| 1.2.0   | ode8, ode1be, ode23s, ode23t, ode23tb et VariableStepDiscrete implémentés (ode14x est exécuté par ode1be) ; paramètres de modèle MaxOrder, SolverJacobianMethodControl, MaxConsecutiveZCs, ConsecutiveZCsStepRelTol, MaxConsecutiveZCsMsg, MaxConsecutiveMinStep, EnableFixedStepZeroCrossing, OutputOption, OutputTimes et Refine. |

<!--
## 👤 Auteur

Allan CORNET
-->
