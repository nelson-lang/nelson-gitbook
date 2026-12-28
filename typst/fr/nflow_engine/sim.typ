#import "nelson_help.typ": *

= sim <nflow_engine:sim>

Simule un modèle nflow et retourne ses résultats.

== Syntaxe

- #raw("out = sim(model)");
- #raw("out = sim(model, 'StopTime', T)");
- #raw("out = sim(model, 'StopTime', T, 'SampleTime', dt)");
- #raw("out = sim(model, 'StartTime', T0, 'StopTime', T)");
- #raw("out = sim(model, 'EnablePacing', 'off')");
- #raw("out = sim(model, 'Solver', name, 'RelTol', tol, ...)");
- #raw("out = sim(model, 'OutputOption', 'RefineOutputTimes', 'Refine', r)");

== Argument d'entrée

/ model: un système chargé (nom ou handle) ou le chemin d'un fichier .nflow.
/ StartTime: scalaire numérique fini optionnel ; remplace le temps de début du modèle (0 par défaut). L'exécution couvre \[StartTime, StopTime\].
/ StopTime: scalaire numérique fini optionnel ; remplace le temps d'arrêt du modèle. Il doit être supérieur au temps de début.
/ SampleTime: scalaire numérique fini optionnel ; remplace le pas d'échantillonnage du modèle.
/ FixedStep: scalaire numérique fini optionnel ; le pas de base d'une simulation à pas fixe, la même valeur que SampleTime (il l'emporte quand les deux sont donnés).
/ Solver: chaîne optionnelle ; remplace le solveur du modèle. Un nom NFlow ou un nom du standard de fait (voir #nlink(<nflow_engine:set_param>)[set\_param];) ; un nom inconnu est une erreur.
/ RelTol, AbsTol, MaxStep, MinStep, InitialStep: scalaires numériques finis optionnels ; remplacent les tolérances et les bornes de pas d'un solveur à pas variable.
/ ZeroCrossControl: optionnel, 'UseLocalSettings', 'EnableAll' ou 'DisableAll' ; remplace la détection des passages par zéro du modèle.
/ MaxOrder, SolverJacobianMethodControl, MaxConsecutiveZCs, ConsecutiveZCsStepRelTol, MaxConsecutiveZCsMsg, MaxConsecutiveMinStep, EnableFixedStepZeroCrossing, OutputOption, OutputTimes, Refine: optionnels ; remplacent le réglage de solveur de même nom du modèle (valeurs comme dans #nlink(<nflow_engine:set_param>)[set\_param];). Une valeur erronée est une erreur qui nomme le réglage.
/ EnablePacing: optionnel, 'on' ou 'off' (ou un logique) : 'on' cale l'exécution sur l'horloge réelle, 'off' l'exécute aussi vite que possible. Sans cette option, un modèle qui contient des blocs du tableau de bord est calé sur l'horloge réelle.

== Argument de sortie

/ out: une structure avec un champ par bloc To Workspace (son VariableName) plus 'tout' (le vecteur temps).

== Description

#strong[sim]; simule le modèle #strong[model]; et retourne ses résultats.

 Les blocs From Workspace lisent leur signal dans le workspace de base : définissez ces variables avant d'appeler #strong[sim];. Les blocs To Workspace écrivent leur résultat dans le workspace de base (comme lors d'un run interactif) et sont aussi exposés comme champs de #strong[out]; (par exemple #strong[out.simout];).

 C'est un raccourci au-dessus du moteur headless #strong[\_\_nflow\_simulate\_\_]; : il lit le document du modèle, applique les surcharges optionnelles #strong[StartTime]; \/ #strong[StopTime]; \/ #strong[SampleTime];, lance le moteur et collecte les résultats.

 #strong[Temps de début.]; L'exécution couvre \[#strong[StartTime];, #strong[StopTime];\] : #strong[tout]; commence à #strong[StartTime]; et chaque bloc (horloge, sources, FMU, intégrateurs) voit le temps absolu. La valeur du modèle se règle avec #strong[set\_param(model, 'StartTime', T0)]; et est enregistrée dans le fichier sous #strong[startTime];.

 #strong[Solveur.]; La configuration du solveur du modèle (#strong[Solver];, #strong[RelTol];, #strong[AbsTol];, #strong[MaxStep];, #strong[MinStep];, #strong[InitialStep];, #strong[ZeroCrossControl];, #strong[MaxOrder];, #strong[SolverJacobianMethodControl];, #strong[MaxConsecutiveZCs];, #strong[ConsecutiveZCsStepRelTol];, #strong[MaxConsecutiveZCsMsg];, #strong[MaxConsecutiveMinStep];, #strong[EnableFixedStepZeroCrossing];, #strong[OutputOption];, #strong[OutputTimes];, #strong[Refine];, réglée avec #strong[set\_param];) est utilisée, et chaque option de même nom la remplace pour cette simulation. Solveurs à pas fixe : #strong[discrete]; (par défaut), #strong[ode1]; à #strong[ode5];, #strong[ode8];, #strong[ode1be]; ; solveurs à pas variable : #strong[ode23];, #strong[ode45];, #strong[ode23s];, #strong[ode23t];, #strong[ode23tb];, #strong[VariableStepDiscrete];, les solveurs CVODES et le solveur DAE #strong[idas];. Les autres noms du standard de fait sont acceptés : #strong[ode113]; est exécuté par #strong[cvodesAdams]; ; #strong[ode15s]; par #strong[cvodesBdf]; ; #strong[daessc]; par #strong[idas]; ; #strong[ode14x]; par #strong[ode1be]; ; #strong[FixedStepDiscrete]; est #strong[discrete];. Une telle substitution émet l'avertissement #strong[Nelson:nflow\_engine:solverSubstituted];, qui nomme les deux solveurs ; le résultat de #strong[\_\_nflow\_simulate\_\_]; la liste dans son champ #strong[warnings]; (code #strong[solverSubstituted];).

 #strong[Champs de temps.]; Le modèle enregistre #strong[runtime];, #strong[sampleTime]; et #strong[startTime]; sous forme de nombres. Une valeur texte (par exemple #strong["runtime": "10"];) est une erreur qui nomme le champ.

 #strong[Chemins relatifs.]; Le chemin relatif d'une ressource du modèle (le paquet d'un bloc FMU) est résolu par rapport au dossier du fichier du modèle, y compris pour un modèle chargé, quel que soit le dossier courant. Simuler un modèle chargé ne change ni son nom de fichier ni son état de modifications non enregistrées.

 #strong[Callback StopFcn.]; Si le modèle porte un champ de premier niveau #strong[stopFcn]; (un texte de commandes Nelson), il s'exécute dans le workspace de base une fois la simulation arrêtée, avec le résultat exposé comme #strong[out];. Il ne se déclenche que lors d'un run de simulation (jamais au chargement du modèle) et s'exécute même sans sortie demandée : un modèle dont le #strong[stopFcn]; est #strong[NFlow.plotScopes(out)]; ouvre ainsi ses scopes automatiquement. Le bouton Run de l'éditeur nflow déclenche le même #strong[stopFcn];. Un callback en échec émet un avertissement sans interrompre le run déjà terminé.


== Exemples

Lancer une démo autonome et relire le signal journalisé

``````matlab
model = [modulepath('nflow_blocks'), '/examples/workspace/To_Workspace_Demo.nflow'];
out = sim(model, 'StopTime', 5);
plot(out.simout.time, out.simout.signals.values);
``````

Alimenter un bloc From Workspace depuis le workspace de base

``````matlab
t = (0:0.01:10)';
simin = [t, sin(2*pi*0.5*t)];
out = sim([modulepath('nflow_blocks'), '/examples/workspace/From_Workspace_Demo.nflow']);
``````


== Voir aussi

#nlink(<nflow_engine:nflow_build_model>)[nflow\_build\_model];, #nlink(<nflow_engine:load_system>)[load\_system];, #nlink(<nflow_engine:new_system>)[new\_system];, #nlink(<nflow_blocks:source.FromWorkspace>)[FromWorkspace];, #nlink(<nflow_blocks:sink.ToWorkspace>)[ToWorkspace];, #nlink(<nflow_engine:NFlow.plotScopes>)[NFlow.plotScopes];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [1.1.0], [Option StartTime; les chemins relatifs des ressources sont résolus par rapport au dossier du fichier du modèle.],
  [1.2.0], [Option EnablePacing ; un runtime, sampleTime ou startTime texte est une erreur.],
  [1.3.0], [Noms de solveurs du standard de fait (avertissement solverSubstituted) ; options FixedStep, MinStep, InitialStep et ZeroCrossControl ; une option Solver 'discrete' remplace le solveur du modèle.],
  [1.4.0], [ode8, ode1be, ode23s, ode23t, ode23tb et VariableStepDiscrete s'exécutent tels quels ; options MaxOrder, SolverJacobianMethodControl, MaxConsecutiveZCs, ConsecutiveZCsStepRelTol, MaxConsecutiveZCsMsg, MaxConsecutiveMinStep, EnableFixedStepZeroCrossing, OutputOption, OutputTimes et Refine.],
)

// Auteur: Allan CORNET
