#import "nelson_help.typ": *

= more <console:more>

Afficher les longues sorties page par page.

== Syntaxe

- #raw("more on");
- #raw("more off");
- #raw("more(n)");
- #raw("more");

== Argument d'entrée

/ n: un entier positif : nombre de lignes par page

== Description

#strong[more on]; affiche les sorties page par page dans un terminal interactif. La page suit la hauteur du terminal.

 #strong[more off]; affiche les sorties sans interruption. C'est l'état par défaut.

 #strong[more(n)]; active la pagination avec #strong[n]; lignes par page.

 #strong[more]; sans argument passe d'un état à l'autre.

 Quand une page est pleine, Nelson affiche #strong[-- more --]; et attend une touche :

 

- Entrée : afficher la ligne suivante
- q : ignorer la sortie jusqu'à la prochaine invite
- Ctrl+C : ignorer la sortie et interrompre l'exécution
- toute autre touche : afficher la page suivante La pagination n'a pas d'effet si l'entrée ou la sortie est redirigée, ni dans l'interface graphique, où la sortie peut défiler. Les messages d'erreur ne sont jamais paginés.


== Exemple

Afficher un long vecteur par pages de 10 lignes

``````matlab
more(10)
disp((1:30)')
more off
``````


== Voir aussi

#nlink(<console:terminal_size>)[terminal\_size];, #nlink(<console:clc>)[clc];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
