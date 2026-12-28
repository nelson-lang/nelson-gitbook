#import "nelson_help.typ": *

= nelson.io.gzip <file_archiver:nelson_io_gzip>

Compresse et décompresse des données gzip et des fichiers .gz.

== Syntaxe

- #raw("bytes = nelson.io.gzip.compress(data)");
- #raw("bytes = nelson.io.gzip.compress(data, 'Level', level)");
- #raw("data = nelson.io.gzip.decompress(bytes)");
- #raw("data = nelson.io.gzip.decompress(bytes, 'MaxSize', maxsize)");
- #raw("data = nelson.io.gzip.decompress(bytes, 'MaxSize', maxsize, 'MaxCompressionRatio', maxratio)");
- #raw("txt = nelson.io.gzip.decompresstext(bytes)");
- #raw("txt = nelson.io.gzip.decompresstext(bytes, 'Encoding', encoding, 'MaxSize', maxsize)");
- #raw("txt = nelson.io.gzip.decompresstext(bytes, 'MaxCompressionRatio', maxratio)");
- #raw("destination = nelson.io.gzip.compressfile(source)");
- #raw("destination = nelson.io.gzip.compressfile(source, destination, 'Level', level)");
- #raw("destination = nelson.io.gzip.decompressfile(source)");
- #raw("destination = nelson.io.gzip.decompressfile(source, destination, 'MaxSize', maxsize)");
- #raw("destination = nelson.io.gzip.decompressfile(source, destination, 'MaxSize', maxsize, 'MaxCompressionRatio', maxratio)");
- #raw("fid = nelson.io.gzip.fopen(source)");
- #raw("fid = nelson.io.gzip.fopen(source, 'r', encoding, 'MaxSize', maxsize)");
- #raw("fid = nelson.io.gzip.fopen(filename, 'w', encoding, 'Level', level)");
- #raw("fid = nelson.io.gzip.fopen(filename, 'a')");
- #raw("fid = nelson.io.gzip.fopen([], 'w')");
- #raw("bytes = nelson.io.gzip.tobytes(fid)");
- #raw("tf = nelson.io.gzip.isavailable()");
- #raw("v = nelson.io.gzip.version()");

== Argument d'entrée

/ data: vecteur uint8, vecteur de caractères ou chaîne scalaire (le texte est compressé en UTF-8).
/ bytes: un vecteur uint8 : un ou plusieurs membres gzip.
/ level: niveau de compression : de 0 (sans compression) à 9 (compact), -1 pour la valeur par défaut de zlib (6). Par défaut : -1.
/ maxsize: taille décompressée maximale acceptée, en octets (par défaut : Inf).
/ maxratio: un nombre positif : des données dont la taille décompressée dépasse maxratio fois leur taille compressée provoquent une erreur (par défaut : Inf, sans limite).
/ encoding: un vecteur de caractères : encodage utilisé pour décoder ou encoder les données (par défaut : 'UTF-8').
/ source, destination: chaînes : noms de fichiers. Par défaut, compressfile ajoute '.gz' et decompressfile le retire.
/ source: pour fopen : nom d'un fichier .gz, octets uint8 ou URL http\/https (lecture seule).
/ filename: une chaîne : fichier .gz à écrire ('w') ou à compléter ('a').

== Argument de sortie

/ bytes, data: vecteurs ligne uint8.
/ txt: un vecteur de caractères : texte décompressé.
/ destination: un vecteur de caractères : nom du fichier écrit.
/ tf: un logique : toujours vrai, gzip est présent dans toutes les versions.
/ v: une chaîne : version de la bibliothèque zlib.
/ fid: un identificateur de fichier pour fread, fgetl, fgets, fscanf, textscan, fwrite, fprintf, feof, ftell, fseek, frewind et fclose.

== Description

#strong[nelson.io.gzip]; compresse et décompresse des données au format gzip (RFC 1952) avec la bibliothèque zlib, en mémoire ou entre fichiers.

 La décompression vérifie la somme de contrôle de chaque membre et s'arrête sur une erreur si les données sont tronquées ou abîmées. Plusieurs membres gzip placés les uns à la suite des autres sont lus comme un seul flux.

 #strong[decompresstext]; décode les octets décompressés en texte.

 #strong[MaxSize]; protège contre des données qui se décompressent bien au-delà de la taille attendue.

 #strong[MaxCompressionRatio]; est contrôlé pendant la décompression par #strong[decompress];, #strong[decompresstext]; et #strong[decompressfile];. #strong[decompressfile]; s'arrête aussi quand la sortie dépasserait l'espace disque libre de la destination. En cas d'échec, aucun fichier de destination ne reste.

 Les fichiers sont traités par blocs : leur taille n'est pas limitée par la mémoire. La destination est écrite dans un fichier temporaire et ne remplace le fichier final qu'en cas de succès.

 #strong[decompressfile]; sans destination retire l'extension '.gz' ; un nom de source sans cette extension provoque l'erreur #strong[Nelson:io:gzip:destinationExpected];.

 #strong[fopen]; ouvre des données gzip comme un identificateur de fichier : les fonctions de fichier habituelles les lisent ou les écrivent bloc par bloc. Une URL est d'abord téléchargée dans un fichier temporaire. Un fichier .gz écrit ainsi apparaît sous son nom quand #strong[fclose]; réussit.

 Le mode 'a' ajoute un nouveau membre gzip à la fin d'un fichier .gz existant : la lecture du fichier renvoie alors les anciennes données suivies des nouvelles.

 #strong[tobytes]; termine un écrivain ouvert avec #strong[fopen(\[\], 'w')];, ferme son identificateur et renvoie les octets compressés.

 Le positionnement est exact. Les octets décodés sont conservés dans un fichier temporaire : reculer n'est lent que la première fois.


== Bibliographie

RFC 1952 : GZIP file format specification version 4.3.

== Exemples

Compresser du texte en mémoire

``````matlab
text = repmat('gzip ', 1, 100);
packed = nelson.io.gzip.compress(text, 'Level', 9);
[numel(text), numel(packed)]
isequal(nelson.io.gzip.decompresstext(packed), text)
nelson.io.gzip.version()

``````

Compresser un fichier puis le restaurer

``````matlab
folder = tempname();
mkdir(folder);
source = fullfile(folder, 'gzip_example.txt');
filewrite(source, repmat(sprintf('line\n'), 1, 1000));
packed = nelson.io.gzip.compressfile(source)
delete(source);
restored = nelson.io.gzip.decompressfile(packed)
rmdir(folder, 's');

``````

Écrire, compléter et lire un fichier .gz avec des identificateurs de fichier

``````matlab
filename = [tempname(), '.gz'];
fid = nelson.io.gzip.fopen(filename, 'w');
fprintf(fid, 'line %d\n', 1:2);
fclose(fid);
fid = nelson.io.gzip.fopen(filename, 'a');
fprintf(fid, 'line %d\n', 3);
fclose(fid);
fid = nelson.io.gzip.fopen(filename);
first = fgetl(fid)
rest = fread(fid, [1, Inf], '*char')
fclose(fid);
delete(filename);

``````

Écrire des données gzip en mémoire

``````matlab
fid = nelson.io.gzip.fopen([], 'w');
fprintf(fid, '%d,%g\n', [1:3; (1:3) / 10]);
bytes = nelson.io.gzip.tobytes(fid);
fid = nelson.io.gzip.fopen(bytes);
C = textscan(fid, '%d,%f')
fclose(fid);

``````


== Voir aussi

#nlink(<file_archiver:gzip>)[gzip];, #nlink(<file_archiver:gunzip>)[gunzip];, #nlink(<file_archiver:nelson_io_zstd>)[nelson.io.zstd];, #nlink(<file_archiver:nelson_io_tar>)[nelson.io.tar];, #nlink(<stream_manager:fopen>)[fopen];, #nlink(<stream_manager:fread>)[fread];, #nlink(<stream_manager:textscan>)[textscan];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale, avec l'option MaxCompressionRatio],
)

// Auteur: Allan CORNET
