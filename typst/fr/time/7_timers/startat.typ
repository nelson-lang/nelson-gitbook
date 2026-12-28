#import "../nelson_help.typ": *

= startat <time:7_timers.startat>

Démarrer un timer a une date et une heure spécifiées.

== Syntaxe

- #raw("startat(t, firingTime)");
- #raw("startat(t, year, month, day)");
- #raw("startat(t, year, month, day, hour, minute, second)");

== Argument d'entrée

/ t: Objet timer ou tableau d'objets timer.
/ firingTime: Heure de démarrage sous forme de numéro de date série, vecteur de date, valeur datetime, vecteur de caractères ou chaîne scalaire.
/ year, month, day, hour, minute, second: Composants de date et d'heure. Les entrées hour, minute et second sont optionnelles.

== Description

#strong[startat]; démarre le timer a une date et une heure futures. L'heure de démarrage doit être dans le futur et a au plus 25 jours de l'heure courante.

 Pour un tableau de timers, l'heure de démarrage peut être scalaire ou contenir une heure de démarrage pour chaque timer du tableau.


== Exemples

Démarrer un timer environ deux secondes après l'instant courant.

``````matlab
t = timer('TimerFcn', @(src, event) disp('future timer fired'));
startat(t, now() + 2 / 86400);
wait(t);
delete(t);
``````

Utiliser les composants de date et d'heure pour planifier un timer.

``````matlab
t = timer('TimerFcn', @(src, event) disp('scheduled'));
v = datevec(now() + 2 / 86400);
startat(t, v(1), v(2), v(3), v(4), v(5), v(6));
wait(t);
delete(t);
``````


== Voir aussi

#nlink(<time:7_timers.timer>)[timer];, #nlink(<time:7_timers.start>)[start];, #nlink(<time:7_timers.wait>)[wait];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
