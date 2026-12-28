# sim

Simule un modèle nflow et retourne ses résultats.

## 📝 Syntaxe

- out = sim(model)
- out = sim(model, 'StopTime', T)
- out = sim(model, 'StopTime', T, 'SampleTime', dt)
- out = sim(model, 'StartTime', T0, 'StopTime', T)
- out = sim(model, 'EnablePacing', 'off')
- out = sim(model, 'Solver', name, 'RelTol', tol, ...)
- out = sim(model, 'OutputOption', 'RefineOutputTimes', 'Refine', r)

## 📥 Argument d'entrée

- model - un système chargé (nom ou handle) ou le chemin d'un fichier .nflow.
- StartTime - scalaire numérique fini optionnel ; remplace le temps de début du modèle (0 par défaut). L'exécution couvre [StartTime, StopTime].
- StopTime - scalaire numérique fini optionnel ; remplace le temps d'arrêt du modèle. Il doit être supérieur au temps de début.
- SampleTime - scalaire numérique fini optionnel ; remplace le pas d'échantillonnage du modèle.
- FixedStep - scalaire numérique fini optionnel ; le pas de base d'une simulation à pas fixe, la même valeur que SampleTime (il l'emporte quand les deux sont donnés).
- Solver - chaîne optionnelle ; remplace le solveur du modèle. Un nom NFlow ou un nom du standard de fait (voir [set_param](../nflow_engine/set_param.md)) ; un nom inconnu est une erreur.
- RelTol, AbsTol, MaxStep, MinStep, InitialStep - scalaires numériques finis optionnels ; remplacent les tolérances et les bornes de pas d'un solveur à pas variable.
- ZeroCrossControl - optionnel, 'UseLocalSettings', 'EnableAll' ou 'DisableAll' ; remplace la détection des passages par zéro du modèle.
- MaxOrder, SolverJacobianMethodControl, MaxConsecutiveZCs, ConsecutiveZCsStepRelTol, MaxConsecutiveZCsMsg, MaxConsecutiveMinStep, EnableFixedStepZeroCrossing, OutputOption, OutputTimes, Refine - optionnels ; remplacent le réglage de solveur de même nom du modèle (valeurs comme dans [set_param](../nflow_engine/set_param.md)). Une valeur erronée est une erreur qui nomme le réglage.
- EnablePacing - optionnel, 'on' ou 'off' (ou un logique) : 'on' cale l'exécution sur l'horloge réelle, 'off' l'exécute aussi vite que possible. Sans cette option, un modèle qui contient des blocs du tableau de bord est calé sur l'horloge réelle.

## 📤 Argument de sortie

- out - une structure avec un champ par bloc To Workspace (son VariableName) plus 'tout' (le vecteur temps).

## 📄 Description


<b>sim</b> simule le modèle <b>model</b> et retourne ses résultats. 

Les blocs From Workspace lisent leur signal dans le workspace de base : définissez ces variables avant d'appeler <b>sim</b>. Les blocs To Workspace écrivent leur résultat dans le workspace de base (comme lors d'un run interactif) et sont aussi exposés comme champs de <b>out</b> (par exemple <b>out.simout</b>). 

C'est un raccourci au-dessus du moteur headless <b>\_\_nflow\_simulate\_\_</b> : il lit le document du modèle, applique les surcharges optionnelles <b>StartTime</b> / <b>StopTime</b> / <b>SampleTime</b>, lance le moteur et collecte les résultats. 

<b>Temps de début.</b> L'exécution couvre [<b>StartTime</b>, <b>StopTime</b>] : <b>tout</b> commence à <b>StartTime</b> et chaque bloc (horloge, sources, FMU, intégrateurs) voit le temps absolu. La valeur du modèle se règle avec <b>set\_param(model, 'StartTime', T0)</b> et est enregistrée dans le fichier sous <b>startTime</b>. 

<b>Solveur.</b> La configuration du solveur du modèle (<b>Solver</b>, <b>RelTol</b>, <b>AbsTol</b>, <b>MaxStep</b>, <b>MinStep</b>, <b>InitialStep</b>, <b>ZeroCrossControl</b>, <b>MaxOrder</b>, <b>SolverJacobianMethodControl</b>, <b>MaxConsecutiveZCs</b>, <b>ConsecutiveZCsStepRelTol</b>, <b>MaxConsecutiveZCsMsg</b>, <b>MaxConsecutiveMinStep</b>, <b>EnableFixedStepZeroCrossing</b>, <b>OutputOption</b>, <b>OutputTimes</b>, <b>Refine</b>, réglée avec <b>set\_param</b>) est utilisée, et chaque option de même nom la remplace pour cette simulation. Solveurs à pas fixe : <b>discrete</b> (par défaut), <b>ode1</b> à <b>ode5</b>, <b>ode8</b>, <b>ode1be</b> ; solveurs à pas variable : <b>ode23</b>, <b>ode45</b>, <b>ode23s</b>, <b>ode23t</b>, <b>ode23tb</b>, <b>VariableStepDiscrete</b>, les solveurs CVODES et le solveur DAE <b>idas</b>. Les autres noms du standard de fait sont acceptés : <b>ode113</b> est exécuté par <b>cvodesAdams</b> ; <b>ode15s</b> par <b>cvodesBdf</b> ; <b>daessc</b> par <b>idas</b> ; <b>ode14x</b> par <b>ode1be</b> ; <b>FixedStepDiscrete</b> est <b>discrete</b>. Une telle substitution émet l'avertissement <b>Nelson:nflow\_engine:solverSubstituted</b>, qui nomme les deux solveurs ; le résultat de <b>\_\_nflow\_simulate\_\_</b> la liste dans son champ <b>warnings</b> (code <b>solverSubstituted</b>). 

<b>Champs de temps.</b> Le modèle enregistre <b>runtime</b>, <b>sampleTime</b> et <b>startTime</b> sous forme de nombres. Une valeur texte (par exemple <b>"runtime": "10"</b>) est une erreur qui nomme le champ. 

<b>Chemins relatifs.</b> Le chemin relatif d'une ressource du modèle (le paquet d'un bloc FMU) est résolu par rapport au dossier du fichier du modèle, y compris pour un modèle chargé, quel que soit le dossier courant. Simuler un modèle chargé ne change ni son nom de fichier ni son état de modifications non enregistrées. 

<b>Callback StopFcn.</b> Si le modèle porte un champ de premier niveau <b>stopFcn</b> (un texte de commandes Nelson), il s'exécute dans le workspace de base une fois la simulation arrêtée, avec le résultat exposé comme <b>out</b>. Il ne se déclenche que lors d'un run de simulation (jamais au chargement du modèle) et s'exécute même sans sortie demandée : un modèle dont le <b>stopFcn</b> est <b>NFlow.plotScopes(out)</b> ouvre ainsi ses scopes automatiquement. Le bouton Run de l'éditeur nflow déclenche le même <b>stopFcn</b>. Un callback en échec émet un avertissement sans interrompre le run déjà terminé.

## 💡 Exemples

Lancer une démo autonome et relire le signal journalisé

```matlab
model = [modulepath('nflow_blocks'), '/examples/workspace/To_Workspace_Demo.nflow'];
out = sim(model, 'StopTime', 5);
plot(out.simout.time, out.simout.signals.values);
```
Alimenter un bloc From Workspace depuis le workspace de base

```matlab
t = (0:0.01:10)';
simin = [t, sin(2*pi*0.5*t)];
out = sim([modulepath('nflow_blocks'), '/examples/workspace/From_Workspace_Demo.nflow']);
```


## 🔗 Voir aussi

[nflow_build_model](../nflow_engine/nflow_build_model.md), [load_system](../nflow_engine/load_system.md), [new_system](../nflow_engine/new_system.md), [FromWorkspace](../nflow_blocks/source/FromWorkspace.md), [ToWorkspace](../nflow_blocks/sink/ToWorkspace.md), [NFlow.plotScopes](../nflow_engine/NFlow.plotScopes.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 1.1.0   | Option StartTime; les chemins relatifs des ressources sont résolus par rapport au dossier du fichier du modèle. |
| 1.2.0   | Option EnablePacing ; un runtime, sampleTime ou startTime texte est une erreur. |
| 1.3.0   | Noms de solveurs du standard de fait (avertissement solverSubstituted) ; options FixedStep, MinStep, InitialStep et ZeroCrossControl ; une option Solver 'discrete' remplace le solveur du modèle. |
| 1.4.0   | ode8, ode1be, ode23s, ode23t, ode23tb et VariableStepDiscrete s'exécutent tels quels ; options MaxOrder, SolverJacobianMethodControl, MaxConsecutiveZCs, ConsecutiveZCsStepRelTol, MaxConsecutiveZCsMsg, MaxConsecutiveMinStep, EnableFixedStepZeroCrossing, OutputOption, OutputTimes et Refine. |

<!--
## 👤 Auteur

Allan CORNET
-->
