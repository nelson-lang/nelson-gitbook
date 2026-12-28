#import "nelson_help.typ": *

= nelson.ai.attachImage <ai:nelson.ai.attachImage>

Attache une image aux options IA pour un modèle de vision.

== Syntaxe

- #raw("options = nelson.ai.attachImage(options, imagePath)");

== Argument d'entrée

/ options: une structure d'options IA, telle que retournée par #strong[nelson.ai.options];.
/ imagePath: une chaîne de caractères : le chemin d'un fichier image sur le disque.

== Argument de sortie

/ options: les mêmes options avec l'image ajoutée à leur champ #strong[Images];.

== Description

#strong[nelson.ai.attachImage]; lit un fichier image, l'encode en base64 et l'ajoute au champ #strong[Images]; des options, afin qu'un modèle capable de vision reçoive l'image en même temps que la requête passée à #strong[nelson.ai.ask];.

 Le champ #strong[Images]; est un tableau de cellules de chaînes base64. Appeler #strong[nelson.ai.attachImage]; plusieurs fois attache plusieurs images.

 Lorsque le fichier n'existe pas ou ne peut pas être lu, les options sont retournées inchangées.


== Exemple

Attacher une image et demander à un modèle de vision de la décrire.

``````matlab

opts = nelson.ai.options('Provider', 'ollama', 'Model', 'llava:latest');
opts = nelson.ai.attachImage(opts, [nelsonroot(), '/resources/fruits.png']);
answer = nelson.ai.ask('Describe this image.', opts)

``````


== Voir aussi

#nlink(<ai:nelson.ai.ask>)[nelson.ai.ask];, #nlink(<ai:nelson.ai.options>)[nelson.ai.options];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)
