#import "nelson_help.typ": *

= nelson.io.ZipArchive <file_archiver:class_ZipArchive>

Archive ZIP ouverte renvoyée par nelson.io.zip.open.

== Syntaxe

- #raw("z = nelson.io.zip.open(filename, mode)");

== Argument de sortie

/ z: un objet handle #strong[nelson.io.ZipArchive];.

== Description

#strong[nelson.io.ZipArchive]; garde une archive ZIP ouverte entre les appels.

 Propriétés en lecture seule : #strong[Source]; (nom du fichier, vide pour une archive en mémoire), #strong[Mode];, #strong[Compression]; et #strong[Level]; (valeurs par défaut des nouvelles entrées), #strong[Encryption]; ("none", ou la méthode qui chiffre les fichiers écrits : "aes256", "aes128" ou "zipcrypto") et #strong[IsOpen];. Les archives chiffrées en AES-192 peuvent toujours être lues.

 Méthodes : #strong[entries];, #strong[read];, #strong[readtext];, #strong[write];, #strong[add];, #strong[tobytes];, #strong[fopen]; et #strong[close];, avec les mêmes arguments que les fonctions #strong[nelson.io.zip];, sans le premier.

 L'affichage de l'objet montre ces propriétés. La suppression de l'objet ferme l'archive.


== Exemple

``````matlab
z = nelson.io.zip.open([], 'w', 'Compression', 'store')
z.write('a.txt', 'abc');
z.IsOpen
bytes = z.tobytes();
z.IsOpen

``````


== Voir aussi

#nlink(<file_archiver:nelson_io_zip>)[nelson.io.zip];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
  [2.0.0], [propriété Encryption ajoutée],
)

// Auteur: Allan CORNET
