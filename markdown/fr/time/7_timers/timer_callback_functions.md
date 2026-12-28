# Fonctions de callback de timer

Définir les commandes exécutées lors des événements de timer.

## 📄 Description


Les callbacks de timer peuvent être retardes lorsqu'un autre callback ou une tâche coûteuse en CPU est déjà en cours. 

Un objet timer possède quatre propriétés de callback. <b>StartFcn</b> s'exécute lorsque le timer démarre. <b>TimerFcn</b> s'exécute lorsque le timer se déclenche. <b>StopFcn</b> s'exécute lorsque le timer s'arrête normalement ou après une erreur. <b>ErrorFcn</b> s'exécute lorsqu'un callback de timer signale une erreur. 

Définissez une propriété de callback avec l'une des valeurs suivantes : 

| Valeur | Utilisation | 
| --- | --- | 
| Handle de fonction | Utilise une fonction qui accepte l'objet timer et une structure d'événement, par exemple **@myTimerFcn** ou **@(src,event)disp(event.Type)**. | 
| Tableau de cellules | Passe des arguments supplémentaires après l'objet timer et la structure d'événement. Le premier élément de la cellule est le handle de fonction, suivi des arguments supplémentaires. | 
| Vecteur de caractères ou chaîne scalaire | Évalue directement des commandes Nelson. Ces callbacks ne reçoivent pas l'objet timer ni la structure d'événement comme arguments d'entrée. | 

 

Les callbacks spécifiés par handle de fonction ou tableau de cellules reçoivent l'objet timer comme premier argument d'entrée et une structure d'événement comme second argument d'entrée. La structure d'événement possède les champs <b>Type</b> et <b>Data</b>. <b>Type</b> vaut <b>StartFcn</b>, <b>TimerFcn</b>, <b>StopFcn</b> ou <b>ErrorFcn</b>. <b>Data.time</b> contient l'heure de l'événement sous forme de numéro de date série. 

Pour les callbacks avec des arguments propres a l'application, utilisez un tableau de cellules. Nelson appelle la fonction avec l'objet timer, la structure d'événement, puis les arguments supplémentaires dans l'ordre ou ils apparaissent dans le tableau de cellules.

## 💡 Exemples

Afficher le type d'événement depuis un callback de timer.

```matlab
t = timer('StartDelay', 0.1, ...
  'TimerFcn', @(src, event) disp(event.Type));
start(t);
wait(t);
delete(t);
```
Passer un argument supplémentaire a un callback avec un tableau de cellules.

```matlab
t = timer('TimerFcn', {@dispTimerMessage, 'timer fired'});
start(t);
wait(t);
delete(t);

function dispTimerMessage(src, event, message)
  disp([event.Type, ': ', message]);
end
```


## 🔗 Voir aussi

[timer](../../time/7_timers/timer.md), [start](../../time/7_timers/start.md), [stop](../../time/7_timers/stop.md), [wait](../../time/7_timers/wait.md), [Conflits de file de timers](../../time/7_timers/timer_queuing_conflicts.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
