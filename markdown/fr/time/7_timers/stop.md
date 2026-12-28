# stop

Arrêter un objet timer en cours d'exécution.

## 📝 Syntaxe

- stop(t)

## 📥 Argument d'entrée

- t - Objet timer ou tableau d'objets timer.

## 📄 Description


<b>stop</b> arrête les timers en cours d'exécution. Si un timer a une propriété <b>StopFcn</b>, Nelson l'exécute lorsque le timer passe de l'état en cours a l'état arrête. 

L'appel de <b>stop</b> sur un timer déjà arrête laisse le timer arrête.

## 💡 Exemple

Arrêter un timer répète avant qu'il atteigne sa limite de tâches.

```matlab
t = timer('ExecutionMode', 'fixedSpacing', ...
  'Period', 0.2, ...
  'TasksToExecute', Inf, ...
  'TimerFcn', @(src, event) disp('tick'), ...
  'StopFcn', @(src, event) disp('stopped'));
start(t);
sleep(0.35);
stop(t);
delete(t);
```


## 🔗 Voir aussi

[timer](../../time/7_timers/timer.md), [start](../../time/7_timers/start.md), [wait](../../time/7_timers/wait.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
