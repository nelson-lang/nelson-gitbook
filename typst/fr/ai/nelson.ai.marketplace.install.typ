#import "nelson_help.typ": *

= nelson.ai.marketplace.install <ai:nelson.ai.marketplace.install>

Installe un paquet de compétence de l'assistant.

== Syntaxe

- #raw("nelson.ai.marketplace.install(source)");

== Argument d'entrée

/ source: une chaîne de caractères : un fichier local #strong[.nmz]; ou #strong[.zip];, ou le nom d'un paquet du catalogue, qui est alors téléchargé d'abord.

== Description

#strong[nelson.ai.marketplace.install]; installe un paquet de compétence de l'assistant dans le répertoire des compétences utilisateur, sous le répertoire des préférences.

 Un paquet #strong[.nmz]; est une archive zip qui contient un fichier #strong[SKILL.md];. Lorsque #strong[source]; est un nom du catalogue, le paquet est téléchargé avec #strong[nelson.ai.marketplace.search]; avant d'être installé ; un nom inconnu lève une erreur.

 Un paquet déjà installé portant le même nom de base est remplacé. Après installation, la compétence apparaît dans #strong[nelson.ai.skills]; avec la source #strong[user];.


== Exemples

Installer un paquet par nom de catalogue.

``````matlab

nelson.ai.marketplace.install('nelson-plotting')

``````

Installer un fichier de paquet local.

``````matlab

nelson.ai.marketplace.install([tempdir(), '/my-skill.nmz'])

``````


== Voir aussi

#nlink(<ai:nelson.ai.marketplace.search>)[nelson.ai.marketplace.search];, #nlink(<ai:nelson.ai.marketplace.installed>)[nelson.ai.marketplace.installed];, #nlink(<ai:nelson.ai.marketplace.remove>)[nelson.ai.marketplace.remove];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)
