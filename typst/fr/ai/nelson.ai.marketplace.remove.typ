#import "nelson_help.typ": *

= nelson.ai.marketplace.remove <ai:nelson.ai.marketplace.remove>

Supprime un paquet de compétence installé de l'assistant.

== Syntaxe

- #raw("nelson.ai.marketplace.remove(name)");

== Argument d'entrée

/ name: une chaîne de caractères : le nom d'un paquet installé, tel que listé par #strong[nelson.ai.marketplace.installed];.

== Description

#strong[nelson.ai.marketplace.remove]; supprime un paquet de compétence installé de l'assistant du répertoire des compétences utilisateur.

 Lorsqu'aucun paquet de ce nom n'est installé, une erreur est levée.


== Exemple

Supprimer un paquet installé.

``````matlab

nelson.ai.marketplace.remove('nelson-plotting')

``````


== Voir aussi

#nlink(<ai:nelson.ai.marketplace.installed>)[nelson.ai.marketplace.installed];, #nlink(<ai:nelson.ai.marketplace.install>)[nelson.ai.marketplace.install];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)
