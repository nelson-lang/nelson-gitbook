#import "nelson_help.typ": *

= gzip <file_archiver:gzip>

Compresser des fichiers en fichiers gzip.

== Syntaxe

- #raw("filenames = gzip(files)");
- #raw("filenames = gzip(files, outputfolder)");

== Argument d'entrée

/ files: un vecteur de caractères, un tableau de cellules de vecteurs de caractères ou un tableau de chaînes : noms des fichiers ou dossiers à compresser. Les jokers '\*' et '?' sont acceptés.
/ outputfolder: un vecteur de caractères ou une chaîne : dossier des fichiers .gz, créé si nécessaire.

== Argument de sortie

/ filenames: un tableau de cellules de vecteurs de caractères : noms des fichiers .gz écrits.

== Description

#strong[gzip]; compresse chaque fichier dans son propre fichier gzip, nommé comme lui avec '.gz' en plus.

 Sans dossier de destination, chaque fichier .gz est écrit à côté de son fichier. Les fichiers d'origine sont conservés.

 Un dossier est compressé de façon récursive, fichier par fichier.

 Quand aucun fichier ne correspond, l'erreur #strong[Nelson:gzip:fileNotFound]; est levée.

 Ctrl+C arrête la compression et supprime le fichier .gz partiel.


== Exemple

``````matlab
folder = tempname();
mkdir(folder);
filewrite(fullfile(folder, 'a.txt'), repmat('a', 1, 1000));
filewrite(fullfile(folder, 'b.txt'), repmat('b', 1, 1000));
filenames = gzip(fullfile(folder, '*.txt'), fullfile(folder, 'packed'))
restored = gunzip(fullfile(folder, 'packed'), fullfile(folder, 'restored'))
rmdir(folder, 's');

``````


== Voir aussi

#nlink(<file_archiver:gunzip>)[gunzip];, #nlink(<file_archiver:nelson_io_gzip>)[nelson.io.gzip];, #nlink(<file_archiver:tar>)[tar];, #nlink(<file_archiver:zip>)[zip];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
