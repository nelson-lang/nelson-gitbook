#import "nelson_help.typ": *

= system <os_functions:system>

Exécution de commandes shell.

== Syntaxe

- #raw("status = system(command)");
- #raw("status = system(command, timeout)");
- #raw("status = dos(command)");
- #raw("status = unix(command)");
- #raw("status = unix(commands)");
- #raw("[status, output, duration] = system(command)");
- #raw("[status, output, duration] = dos(command)");
- #raw("[status, output, duration] = unix(command)");
- #raw("[status, output, duration] = system(command, '-echo')");
- #raw("[status, output, duration] = dos(command, '-echo')");
- #raw("[status, output, duration] = unix(command, '-echo')");
- #raw("[s, outputs, duration] = unix(commands)");
- #raw("[s, outputs, duration] = unix(commands, timeouts)");

== Argument d'entrée

/ command: une chaîne : commande à exécuter dans le shell.
/ commands: une cellule de chaînes ou un tableau de chaînes : commandes à exécuter en parallèle dans le shell.
/ timeout: un entier (scalaire) : arrêter le processus après le timeout en secondes.
/ timeouts: un entier (scalaire : appliqué à toutes les commandes) ou un vecteur : timeout par commande en secondes.

== Argument de sortie

/ status: un entier : code de sortie de la commande.
/ output: une chaîne : sortie de la commande.
/ duration: entier : durée (millisecondes).
/ s: une matrice d'entiers : codes de sortie des commandes (mêmes dimensions que commands).
/ output: un tableau de chaînes : sortie des commandes.
/ duration: une matrice d'entiers : durée de chaque exécution (millisecondes).

== Description

#strong[system]; envoie une chaîne au système d'exploitation pour exécution. La sortie standard et les erreurs standard de la commande shell sont écrites dans le shell appelant.

 #strong[\[status, output\] \= system(command, '-echo')]; force l'affichage de la sortie dans la fenêtre de commande, même si elle est également assignée à une variable.

 Avec au plus un argument de sortie, la sortie de #strong[system(command)]; est affichée. Avec #strong[\[status, output\]];, elle est seulement renvoyée.

 Les fonctions de rappel (callbacks) ne peuvent pas être appelées tant que la commande #strong[system]; n'est pas terminée.

 Nelson convertira les caractères vers l'encodage accepté par votre shell système (ANSI sur Windows par défaut, UTF-8 sur les autres systèmes).

 La commande peut être interrompue avec la touche #strong[CTRL-C];. Dans ce cas, le code de retour sera 258 (WAIT\_TIMEOUT) sous Windows et 134 sur les autres plateformes (128 + SIGABRT) et la#strong[output]; contiendra 'ABORTED'.

 Si la valeur timeout est 0, le timeout est désactivé.


== Exemples

``````matlab
[s,w] = system('dir');
[s,w] = system('dir','-echo');
``````

``````matlab
[s,w] = system(["echo hello", "dir", "echo world"])
``````

``````matlab
tic();[s, w, d] = system(["PING -n 5 127.0.0.1>nul", "PING -n 7 127.0.0.1>nul", "PING -n 10 127.0.0.1>nul"]), toc()
``````

``````matlab
tic();[s, w, d] = system(["PING -n 5 127.0.0.1>nul", "PING -n 7 127.0.0.1>nul", "PING -n 10 127.0.0.1>nul"], [1, 5, 3]), toc()
``````

To detach an system command, include the trailing character, &, in the command argument.

``````matlab
[s,w] = system('notepad &');
``````


== Voir aussi

#nlink(<os_functions:winopen>)[winopen];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET
