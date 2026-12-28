#import "nelson_help.typ": *

= gunzip <file_archiver:gunzip>

Décompresser des fichiers gzip.

== Syntaxe

- #raw("filenames = gunzip(files)");
- #raw("filenames = gunzip(files, outputfolder)");
- #raw("filenames = gunzip(files, outputfolder, 'MaxExtractedSize', maxextractedsize)");
- #raw("filenames = gunzip(files, outputfolder, 'MaxCompressionRatio', maxratio)");
- #raw("filenames = gunzip(files, Name, Value)");

== Argument d'entrée

/ files: un vecteur de caractères, un tableau de cellules de vecteurs de caractères ou un tableau de chaînes : noms de fichiers .gz ou de dossiers, avec les jokers '\*' et '?' ; ou une seule URL http\/https.
/ outputfolder: un vecteur de caractères ou une chaîne : dossier des fichiers décompressés, créé si nécessaire.
/ maxextractedsize: un entier positif ou nul : taille maximale en octets de chaque fichier décompressé (par défaut : Inf, sans limite).
/ maxratio: un nombre positif : un fichier dont la taille décompressée dépasse maxratio fois la taille de son fichier .gz est refusé (par défaut : Inf, sans limite).

== Argument de sortie

/ filenames: un tableau de cellules de vecteurs de caractères : noms des fichiers écrits.

== Description

#strong[gunzip]; décompresse chaque fichier .gz. Le nom de sortie est celui du fichier .gz sans son extension '.gz'.

 Sans dossier de destination, chaque fichier est écrit à côté de son fichier .gz. Un dossier donne tous les fichiers .gz qu'il contient ; les autres fichiers sont ignorés.

 Une URL est d'abord téléchargée dans un fichier temporaire. Sans dossier de destination, le résultat est écrit dans le dossier courant.

 Protection contre les bombes de décompression : #strong[MaxExtractedSize]; limite la taille de chaque fichier décompressé (erreur #strong[Nelson:io:gzip:tooLarge];) et #strong[MaxCompressionRatio]; est contrôlé pendant la décompression. L'écriture s'arrête avec une erreur quand l'espace disque libre de la destination ne suffit pas.

 Plusieurs membres gzip placés les uns à la suite des autres sont décompressés en un seul fichier. Un fichier abîmé provoque une erreur.

 Ctrl+C arrête la décompression et supprime le fichier en cours d'écriture.


== Exemple

``````matlab
folder = tempname();
mkdir(folder);
source = fullfile(folder, 'notes.txt');
filewrite(source, repmat(sprintf('line\n'), 1, 100));
packed = gzip(source)
filenames = gunzip(packed, fullfile(folder, 'out'))
isequal(fileread(filenames{1}), fileread(source))
rmdir(folder, 's');

``````


== Voir aussi

#nlink(<file_archiver:gzip>)[gzip];, #nlink(<file_archiver:nelson_io_gzip>)[nelson.io.gzip];, #nlink(<file_archiver:untar>)[untar];, #nlink(<file_archiver:unzip>)[unzip];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale, avec les options MaxExtractedSize et MaxCompressionRatio],
)

// Auteur: Allan CORNET
