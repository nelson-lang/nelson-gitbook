#import "nelson_help.typ": *

= argv <engine:argv>

Arguments de la ligne de commande de Nelson.

== Syntaxe

- #raw("args = argv()");
- #raw("args = argv('user')");

== Argument d'entrée

/ 'user': renvoie seulement les arguments situés après le séparateur de ligne de commande #strong[--];.

== Argument de sortie

/ args: un tableau de cellules contenant des chaînes de caractères.

== Description

#strong[argv()]; renvoie un tableau de cellules contenant les arguments complets de la ligne de commande Nelson.

 Le premier élément du tableau contient le chemin de l'exécutable lancé.

 #strong[argv('user')]; renvoie uniquement les arguments places après #strong[--];. Le séparateur lui-même n'est pas retourné.

 Si la ligne de commande ne contient pas #strong[--];, #strong[argv('user')]; renvoie un tableau de cellules vide.

 Quand un test est exécuté par #strong[test\_run];, #strong[argv('user')]; peut contenir des arguments utilisateur fournis par le gestionnaire de tests, par exemple des options de contrôle du démarrage placées après #strong[--];.

 Les guillemets utilisés pour grouper des arguments sont traités par le système d'exploitation ou le shell avant le démarrage de Nelson. Nelson conserve les arguments tels qu'ils sont reçus.


== Exemples

``````matlab
argv()
``````

``````matlab
argv('user')
``````

``````matlab
nelson-cli -e "disp(argv('user')); quit" -- "a b" "c d"
``````


== Voir aussi

#nlink(<engine:executable>)[executable];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET
