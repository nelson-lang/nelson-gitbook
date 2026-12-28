#import "nelson_help.typ": *

= unzip <file_archiver:unzip>

Décompresser une archive zip.

== Syntaxe

- #raw("res = unzip(zipname)");
- #raw("res = unzip(zipname, rootdir)");
- #raw("res = unzip(zipname, rootdir, 'MaxExtractedSize', maxextractedsize)");
- #raw("res = unzip(zipname, rootdir, 'MaxCompressionRatio', maxratio)");
- #raw("res = unzip(zipname, Name, Value)");

== Argument d'entrée

/ zipname: une chaîne : nom du fichier d'archive zip, ou URL http ou https d'une archive zip.
/ rootdir: un vecteur de caractères ou une chaîne : chemin racine pour les fichiers à décompresser.
/ maxextractedsize: un entier positif ou nul : nombre total maximal d'octets que l'extraction peut écrire (par défaut : Inf, sans limite).
/ maxratio: un nombre positif : une entrée dont la taille décompressée dépasse maxratio fois sa taille compressée est refusée. Les entrées de 1 Mio ou moins ne sont jamais refusées pour leur taux de compression (par défaut : Inf, sans limite).

== Argument de sortie

/ res: un tableau de cellules de vecteurs de caractères contenant les noms des fichiers décompressés.

== Description

#strong[unzip]; extrait le contenu de l'archive. Les dates de modification de chaque fichier sont conservées.

 Les attributs de l'archive ne sont pas appliqués sous Windows. Sous Linux et macOS, les droits d'exécution des entrées créées sous Unix sont restaurés.

 Une archive absente provoque une erreur et aucun dossier de destination n'est créé. Une entrée dont la somme de contrôle est fausse provoque une erreur.

 Les entrées stockées ou compressées en deflate, zstd, xz, bzip2 ou lzma (méthodes 0, 8, 93, 95, 12 et 14) sont prises en charge. Dans la version WebAssembly, seules les entrées stockées ou compressées en deflate sont prises en charge. Toute autre méthode de compression (par exemple deflate64, méthode 9) provoque une erreur qui indique la méthode et l'entrée.

 Protection contre les bombes de décompression : une archive dont les entrées partagent les mêmes octets (entrées qui se chevauchent) est toujours refusée avec l'erreur #strong[Nelson:io:zip:overlappingEntries];. Une extraction dont la taille totale déclarée dépasse l'espace disque libre de la destination est refusée avec l'erreur #strong[Nelson:file\_archiver:notEnoughSpace];.

 #strong[MaxExtractedSize]; limite la taille totale écrite (erreur #strong[Nelson:file\_archiver:extractedSizeLimit];). #strong[MaxCompressionRatio]; refuse les entrées qui se décompressent trop (erreur #strong[Nelson:file\_archiver:compressionRatioLimit];).

 Ces contrôles utilisent les tailles déclarées dans l'archive et ont lieu avant toute écriture : en cas d'échec, aucun fichier ni dossier de destination n'est créé. Pendant la lecture, une entrée ne peut jamais fournir plus d'octets qu'elle n'en déclare.

 Quand #strong[zipname]; est une URL http ou https, l'archive est d'abord téléchargée dans un fichier temporaire.

 Ctrl+C arrête l'extraction et supprime le fichier en cours d'écriture.


== Exemples

``````matlab
folder = [tempdir(), createGUID()];
mkdir(folder);
filewrite([folder, '/a.txt'], 'first file');
filewrite([folder, '/b.txt'], 'second file');
zip([tempdir(), 'test.zip'], folder);
r = unzip([tempdir(), 'test.zip'], [tempdir(), createGUID()])
``````

Extraire avec des limites contre les bombes de décompression

``````matlab
folder = [tempdir(), createGUID()];
mkdir(folder);
filewrite([folder, '/a.txt'], 'first file');
filewrite([folder, '/b.txt'], 'second file');
zip([tempdir(), 'test.zip'], folder);
r = unzip([tempdir(), 'test.zip'], [tempdir(), createGUID()], 'MaxExtractedSize', 1e9, 'MaxCompressionRatio', 1000)
``````


== Voir aussi

#nlink(<file_archiver:zip>)[zip];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [attributs non appliqués sous Windows, droits d'exécution restaurés sous Unix, contrôle de la somme de contrôle, URL http ou https acceptée, options MaxExtractedSize et MaxCompressionRatio, contrôle des entrées qui se chevauchent et de l'espace disque libre, lecture des entrées zstd, xz, bzip2 et lzma.],
)

// Auteur: Allan CORNET
