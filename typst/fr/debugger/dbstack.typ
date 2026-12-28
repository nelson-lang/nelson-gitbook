#import "nelson_help.typ": *

= dbstack <debugger:dbstack>

Pile d'appels (call stack).

== Syntaxe

- #raw("dbstack");
- #raw("st = dbstack()");
- #raw("dbstack(omit)");
- #raw("[st, I] = dbstack(omit)");
- #raw("dbstack('-completenames')");
- #raw("st = dbstack('-completenames')");
- #raw("dbstack('-completenames', omit)");
- #raw("st = dbstack('-completenames', omit)");

== Argument d'entrée

/ omit: un entier : nombre de trames les plus internes omises (0 par défaut).

== Argument de sortie

/ st: une structure
/ I: un entier : indice dans st de la trame de l'espace de travail courant (1 sauf après dbup).

== Description

#strong[dbstack]; affiche les noms de fichiers et les numéros de ligne des appels de fonctions.

 #strong[dbstack('-completenames')]; affiche les chemins de fichiers complets.

 Une fonction locale est affichée sous la forme #strong[file\>local\_function];, celle que prennent #strong[dbstop]; et #strong[which]; ; le champ #strong[name]; de la sortie contient le nom de la fonction seul.

 La trame de l'espace de travail courant est marquée par #strong[\>];. Les fonctions intégrées n'ont pas de trame.


== Exemple

Creates a myfun.m and calls it.

``````matlab
function myfun(x)
dbstack();
end
``````


== Voir aussi

#nlink(<functions_manager:which>)[which];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [Fonctions locales affichées sous la forme file\>local\_function, une ligne par appel : In nom (line n) ; omit compte les trames affichées ; trame courante marquée ; sortie I.],
)

// Auteur: Allan CORNET
