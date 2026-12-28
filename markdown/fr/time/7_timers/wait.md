# wait

Attendre l'arrêt d'objets timer.

## 📝 Syntaxe

- wait(t)

## 📥 Argument d'entrée

- t - Objet timer ou tableau d'objets timer.

## 📄 Description


<b>wait</b> bloque jusqu'a ce que chaque timer de <b>t</b> soit arrêté. Pendant l'attente, Nelson continue de traiter les callbacks de timer afin que les callbacks planifies puissent se terminer. 

Utilisez <b>wait</b> dans les scripts et les tests lorsque les commandes suivantes dépendent de la fin des callbacks de timer.

## 💡 Exemple

Attendre qu'un timer répète termine toutes les tâches demandées.

```matlab
t = timer('ExecutionMode', 'fixedSpacing', ...
  'Period', 0.05, ...
  'TasksToExecute', 3, ...
  'TimerFcn', @(src, event) disp('tick'));
start(t);
wait(t);
get(t, 'Running')
get(t, 'TasksExecuted')
delete(t);
```


## 🔗 Voir aussi

[timer](../../time/7_timers/timer.md), [start](../../time/7_timers/start.md), [stop](../../time/7_timers/stop.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
