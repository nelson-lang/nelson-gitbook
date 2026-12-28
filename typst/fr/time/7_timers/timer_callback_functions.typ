#import "../nelson_help.typ": *

= Fonctions de callback de timer <time:7_timers.timer_callback_functions>

Définir les commandes exécutées lors des événements de timer.

== Description

Les callbacks de timer peuvent être retardes lorsqu'un autre callback ou une tâche coûteuse en CPU est déjà en cours.

 Un objet timer possède quatre propriétés de callback. #strong[StartFcn]; s'exécute lorsque le timer démarre. #strong[TimerFcn]; s'exécute lorsque le timer se déclenche. #strong[StopFcn]; s'exécute lorsque le timer s'arrête normalement ou après une erreur. #strong[ErrorFcn]; s'exécute lorsqu'un callback de timer signale une erreur.

 Définissez une propriété de callback avec l'une des valeurs suivantes :

 

#table(
  columns: 2,
  [Valeur], [Utilisation], 
  [Handle de fonction], [Utilise une fonction qui accepte l'objet timer et une structure d'événement, par exemple #strong[\@myTimerFcn]; ou #strong[\@(src,event)disp(event.Type)];.], 
  [Tableau de cellules], [Passe des arguments supplémentaires après l'objet timer et la structure d'événement. Le premier élément de la cellule est le handle de fonction, suivi des arguments supplémentaires.], 
  [Vecteur de caractères ou chaîne scalaire], [Évalue directement des commandes Nelson. Ces callbacks ne reçoivent pas l'objet timer ni la structure d'événement comme arguments d'entrée.], 
)
 Les callbacks spécifiés par handle de fonction ou tableau de cellules reçoivent l'objet timer comme premier argument d'entrée et une structure d'événement comme second argument d'entrée. La structure d'événement possède les champs #strong[Type]; et #strong[Data];. #strong[Type]; vaut #strong[StartFcn];, #strong[TimerFcn];, #strong[StopFcn]; ou #strong[ErrorFcn];. #strong[Data.time]; contient l'heure de l'événement sous forme de numéro de date série.

 Pour les callbacks avec des arguments propres a l'application, utilisez un tableau de cellules. Nelson appelle la fonction avec l'objet timer, la structure d'événement, puis les arguments supplémentaires dans l'ordre ou ils apparaissent dans le tableau de cellules.


== Exemples

Afficher le type d'événement depuis un callback de timer.

``````matlab
t = timer('StartDelay', 0.1, ...
  'TimerFcn', @(src, event) disp(event.Type));
start(t);
wait(t);
delete(t);
``````

Passer un argument supplémentaire a un callback avec un tableau de cellules.

``````matlab
t = timer('TimerFcn', {@dispTimerMessage, 'timer fired'});
start(t);
wait(t);
delete(t);

function dispTimerMessage(src, event, message)
  disp([event.Type, ': ', message]);
end
``````


== Voir aussi

#nlink(<time:7_timers.timer>)[timer];, #nlink(<time:7_timers.start>)[start];, #nlink(<time:7_timers.stop>)[stop];, #nlink(<time:7_timers.wait>)[wait];, #nlink(<time:7_timers.timer_queuing_conflicts>)[Conflits de file de timers];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
