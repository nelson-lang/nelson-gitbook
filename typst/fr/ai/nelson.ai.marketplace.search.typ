#import "nelson_help.typ": *

= nelson.ai.marketplace.search <ai:nelson.ai.marketplace.search>

Recherche dans le catalogue de la marketplace de compétences.

== Syntaxe

- #raw("result = nelson.ai.marketplace.search()");
- #raw("result = nelson.ai.marketplace.search(query)");

== Argument d'entrée

/ query: une chaîne de caractères : texte de filtre comparé au nom et à la description de chaque entrée. Lorsqu'elle est omise ou vide, tout le catalogue est retourné.

== Argument de sortie

/ result: un tableau de structures, une entrée par paquet, avec les champs #strong[name];, #strong[description]; et #strong[url];.

== Description

#strong[nelson.ai.marketplace.search]; interroge le catalogue de compétences en ligne et retourne les paquets correspondants.

 Lorsque le catalogue ne peut pas être atteint, un résultat vide est retourné plutôt que de lever une erreur.

 Passez un #strong[name]; de paquet retourné à #strong[nelson.ai.marketplace.install]; pour l'installer.


== Exemples

Lister tout le catalogue.

``````matlab

result = nelson.ai.marketplace.search()

``````

Rechercher un sujet.

``````matlab

result = nelson.ai.marketplace.search('plot')

``````


== Voir aussi

#nlink(<ai:nelson.ai.marketplace.install>)[nelson.ai.marketplace.install];, #nlink(<ai:nelson.ai.marketplace.installed>)[nelson.ai.marketplace.installed];, #nlink(<ai:nelson.ai.skills>)[nelson.ai.skills];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)
