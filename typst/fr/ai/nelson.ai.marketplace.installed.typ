#import "nelson_help.typ": *

= nelson.ai.marketplace.installed <ai:nelson.ai.marketplace.installed>

Liste les paquets de compétence installés de l'assistant.

== Syntaxe

- #raw("result = nelson.ai.marketplace.installed()");

== Argument de sortie

/ result: un tableau de structures, une entrée par paquet installé, avec les champs #strong[name]; et #strong[path];.

== Description

#strong[nelson.ai.marketplace.installed]; liste les paquets de compétence de l'assistant installés dans le répertoire des compétences utilisateur, sous le répertoire des préférences.

 Chaque entrée donne le #strong[name]; du paquet et le #strong[path]; de son dossier installé. Utilisez #strong[nelson.ai.marketplace.remove]; pour en désinstaller un par son nom.


== Exemple

Lister les paquets installés.

``````matlab

result = nelson.ai.marketplace.installed()

``````


== Voir aussi

#nlink(<ai:nelson.ai.marketplace.install>)[nelson.ai.marketplace.install];, #nlink(<ai:nelson.ai.marketplace.remove>)[nelson.ai.marketplace.remove];, #nlink(<ai:nelson.ai.marketplace.search>)[nelson.ai.marketplace.search];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)
