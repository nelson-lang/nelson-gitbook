#import "../nelson_help.typ": *

= timer <time:7_timers.timer>

Créer un objet timer qui exécute des commandes après un délai ou a intervalles répétés.

== Syntaxe

- #raw("t = timer()");
- #raw("t = timer('PropertyName', PropertyValue, ...)");

== Argument d'entrée

/ PropertyName: Nom de propriété de timer.
/ PropertyValue: Valeur affectée à la propriété de timer.

== Argument de sortie

/ t: Objet timer.

== Description

#strong[timer]; crée un objet timer. Un objet timer peut exécuter un callback une seule fois, après un délai, a une date future, ou de manière répétée jusqu'a atteindre le nombre de tâches demande ou jusqu'a son arrêt.

 Le callback à exécuter est stocké dans la propriété #strong[TimerFcn];. Le callback peut être un handle de fonction, un tableau de cellules dont le premier élément est un handle de fonction, un vecteur de caractères ou une chaîne scalaire. Les callbacks par handle de fonction reçoivent l'objet timer et une structure d'événement.

 Les objets timer restent enregistrés après la sortie de portée de la variable qui les contenait. Utilisez #strong[delete]; lorsqu'un timer n'est plus nécessaire.

 Les propriétés importantes d'un timer sont listées ci-dessous.

 

#table(
  columns: 2,
  [Propriété], [Description], 
  [BusyMode], [Action utilisée lorsque les callbacks d'un timer a cadence fixe ne peuvent pas s'exécuter immédiatement : #strong[drop];, #strong[queue]; ou #strong[error];.], 
  [ExecutionMode], [Mode de planification : #strong[singleShot];, #strong[fixedRate];, #strong[fixedDelay]; ou #strong[fixedSpacing];.], 
  [Period], [Temps en secondes entre deux exécutions répétées du timer.], 
  [StartDelay], [Délai en secondes avant la première exécution du timer.], 
  [TasksToExecute], [Nombre de fois ou #strong[TimerFcn]; doit être exécuté. La valeur par défaut est #strong[Inf];.], 
  [TasksExecuted], [Compteur en lecture seule des exécutions de callback terminées.], 
  [Running], [Valeur en lecture seule, #strong[on]; lorsque le timer est actif et #strong[off]; sinon.], 
  [ObjectVisibility], [Visibilité utilisée par #strong[timerfind];. Les timers caches sont quand même retournés par #strong[timerfindall];.], 
)
 Utilisez #strong[start]; pour démarrer un timer immédiatement, #strong[startat]; pour le démarrer a une date et une heure données, #strong[stop]; pour l'arrêter, #strong[wait]; pour bloquer jusqu'a son arrêt et #strong[delete]; pour le supprimer lorsqu'il n'est plus nécessaire.


== Exemples

Créer un timer a exécution unique après un court délai.

``````matlab
t = timer('StartDelay', 0.1, ...
  'TimerFcn', @(src, event) disp('timer fired'));
start(t);
wait(t);
delete(t);
``````

Créer un timer qui s'exécute trois fois et affiche le compteur d'exécution.

``````matlab
t = timer('ExecutionMode', 'fixedSpacing', ...
  'Period', 0.05, ...
  'TasksToExecute', 3, ...
  'TimerFcn', @(src, event) disp(get(src, 'TasksExecuted')));
start(t);
wait(t);
get(t, 'TasksExecuted')
delete(t);
``````


== Voir aussi

#nlink(<time:7_timers.start>)[start];, #nlink(<time:7_timers.startat>)[startat];, #nlink(<time:7_timers.stop>)[stop];, #nlink(<time:7_timers.wait>)[wait];, #nlink(<time:7_timers.timerfind>)[timerfind];, #nlink(<time:7_timers.timerfindall>)[timerfindall];, #nlink(<time:7_timers.timer_callback_functions>)[Fonctions de callback de timer];, #nlink(<time:7_timers.timer_queuing_conflicts>)[Conflits de file de timers];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
