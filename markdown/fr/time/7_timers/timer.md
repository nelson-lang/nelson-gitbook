# timer

Créer un objet timer qui exécute des commandes après un délai ou a intervalles répétés.

## 📝 Syntaxe

- t = timer()
- t = timer('PropertyName', PropertyValue, ...)

## 📥 Argument d'entrée

- PropertyName - Nom de propriété de timer.
- PropertyValue - Valeur affectée à la propriété de timer.

## 📤 Argument de sortie

- t - Objet timer.

## 📄 Description


<b>timer</b> crée un objet timer. Un objet timer peut exécuter un callback une seule fois, après un délai, a une date future, ou de manière répétée jusqu'a atteindre le nombre de tâches demande ou jusqu'a son arrêt. 

Le callback à exécuter est stocké dans la propriété <b>TimerFcn</b>. Le callback peut être un handle de fonction, un tableau de cellules dont le premier élément est un handle de fonction, un vecteur de caractères ou une chaîne scalaire. Les callbacks par handle de fonction reçoivent l'objet timer et une structure d'événement. 

Les objets timer restent enregistrés après la sortie de portée de la variable qui les contenait. Utilisez <b>delete</b> lorsqu'un timer n'est plus nécessaire. 

Les propriétés importantes d'un timer sont listées ci-dessous. 

| Propriété | Description | 
| --- | --- | 
| BusyMode | Action utilisée lorsque les callbacks d'un timer a cadence fixe ne peuvent pas s'exécuter immédiatement : **drop**, **queue** ou **error**. | 
| ExecutionMode | Mode de planification : **singleShot**, **fixedRate**, **fixedDelay** ou **fixedSpacing**. | 
| Period | Temps en secondes entre deux exécutions répétées du timer. | 
| StartDelay | Délai en secondes avant la première exécution du timer. | 
| TasksToExecute | Nombre de fois ou **TimerFcn** doit être exécuté. La valeur par défaut est **Inf**. | 
| TasksExecuted | Compteur en lecture seule des exécutions de callback terminées. | 
| Running | Valeur en lecture seule, **on** lorsque le timer est actif et **off** sinon. | 
| ObjectVisibility | Visibilité utilisée par **timerfind**. Les timers caches sont quand même retournés par **timerfindall**. | 

 

Utilisez <b>start</b> pour démarrer un timer immédiatement, <b>startat</b> pour le démarrer a une date et une heure données, <b>stop</b> pour l'arrêter, <b>wait</b> pour bloquer jusqu'a son arrêt et <b>delete</b> pour le supprimer lorsqu'il n'est plus nécessaire.

## 💡 Exemples

Créer un timer a exécution unique après un court délai.

```matlab
t = timer('StartDelay', 0.1, ...
  'TimerFcn', @(src, event) disp('timer fired'));
start(t);
wait(t);
delete(t);
```
Créer un timer qui s'exécute trois fois et affiche le compteur d'exécution.

```matlab
t = timer('ExecutionMode', 'fixedSpacing', ...
  'Period', 0.05, ...
  'TasksToExecute', 3, ...
  'TimerFcn', @(src, event) disp(get(src, 'TasksExecuted')));
start(t);
wait(t);
get(t, 'TasksExecuted')
delete(t);
```


## 🔗 Voir aussi

[start](../../time/7_timers/start.md), [startat](../../time/7_timers/startat.md), [stop](../../time/7_timers/stop.md), [wait](../../time/7_timers/wait.md), [timerfind](../../time/7_timers/timerfind.md), [timerfindall](../../time/7_timers/timerfindall.md), [Fonctions de callback de timer](../../time/7_timers/timer_callback_functions.md), [Conflits de file de timers](../../time/7_timers/timer_queuing_conflicts.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
