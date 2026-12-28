# Conflits de file de timers

Contrôler le comportement lorsque des callbacks de timer sont encore en file quand un timer a cadence fixe se déclenche à nouveau.

## 📄 Description


L'exécution des callbacks de timer est sérialisée par l'évaluateur. Un timer a cadence fixe peut se declencher à nouveau alors qu'un callback <b>TimerFcn</b> précédent est encore en file ou en cours. La propriété <b>BusyMode</b> contrôle la résolution de ce conflit par Nelson. 

| BusyMode | Comportement | 
| --- | --- | 
| drop | Conserve au plus un callback en attente pour le timer. Les déclenchements supplémentaires sont ignorés. | 
| queue | Met chaque déclenchement en file. Le timer peut continuer à exécuter des callbacks après le passage des heures de déclenchement prévues. | 
| error | Arrête le timer et exécute **ErrorFcn**, puis **StopFcn** si ces callbacks sont définis. | 

 

<b>BusyMode</b> s'applique à l'exécution <b>fixedRate</b>. Pour <b>fixedDelay</b> et <b>fixedSpacing</b>, le déclenchement suivant est planifie après la fin du callback, donc les callbacks ne s'accumulent pas de la même manière.

## 💡 Exemples

Utiliser le mode queue lorsque chaque déclenchement planifie doit être conservé.

```matlab
t = timer('ExecutionMode', 'fixedRate', ...
  'BusyMode', 'queue', ...
  'Period', 0.02, ...
  'TasksToExecute', 3, ...
  'TimerFcn', @(src, event) sleep(0.03));
start(t);
wait(t);
get(t, 'TasksExecuted')
delete(t);
```
Utiliser le mode error pour arrêter le timer lorsque la file de callbacks ne suit pas.

```matlab
t = timer('ExecutionMode', 'fixedRate', ...
  'BusyMode', 'error', ...
  'Period', 0.02, ...
  'TasksToExecute', 5, ...
  'TimerFcn', @(src, event) sleep(0.03), ...
  'ErrorFcn', @(src, event) disp('timer queue conflict'));
start(t);
wait(t);
get(t, 'Running')
delete(t);
```


## 🔗 Voir aussi

[timer](../../time/7_timers/timer.md), [Fonctions de callback de timer](../../time/7_timers/timer_callback_functions.md), [set](../../time/7_timers/timer.set.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
