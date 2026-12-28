#import "nelson_help.typ": *

= nelson.io.zstd <file_archiver:nelson_io_zstd>

Compresse et décompresse des données Zstandard et des fichiers .zst.

== Syntaxe

- #raw("bytes = nelson.io.zstd.compress(data)");
- #raw("bytes = nelson.io.zstd.compress(data, 'Level', level)");
- #raw("bytes = nelson.io.zstd.compress(data, 'Level', level, 'Workers', workers)");
- #raw("data = nelson.io.zstd.decompress(bytes)");
- #raw("data = nelson.io.zstd.decompress(bytes, 'MaxSize', maxsize)");
- #raw("data = nelson.io.zstd.decompress(bytes, 'MaxSize', maxsize, 'MaxCompressionRatio', maxratio)");
- #raw("txt = nelson.io.zstd.decompresstext(bytes)");
- #raw("txt = nelson.io.zstd.decompresstext(bytes, 'Encoding', encoding, 'MaxSize', maxsize)");
- #raw("txt = nelson.io.zstd.decompresstext(bytes, 'MaxCompressionRatio', maxratio)");
- #raw("destination = nelson.io.zstd.compressfile(source)");
- #raw("destination = nelson.io.zstd.compressfile(source, destination, 'Level', level)");
- #raw("destination = nelson.io.zstd.compressfile(source, destination, 'Level', level, 'Workers', workers)");
- #raw("destination = nelson.io.zstd.decompressfile(source)");
- #raw("destination = nelson.io.zstd.decompressfile(source, destination, 'MaxSize', maxsize)");
- #raw("destination = nelson.io.zstd.decompressfile(source, destination, 'MaxSize', maxsize, 'MaxCompressionRatio', maxratio)");
- #raw("fid = nelson.io.zstd.fopen(source)");
- #raw("fid = nelson.io.zstd.fopen(source, 'r', encoding, 'MaxSize', maxsize)");
- #raw("fid = nelson.io.zstd.fopen(source, 'w', encoding, 'Level', level)");
- #raw("fid = nelson.io.zstd.fopen(source, 'w', encoding, 'Level', level, 'Workers', workers)");
- #raw("fid = nelson.io.zstd.fopen(filename, 'w', 'Seekable', true)");
- #raw("fid = nelson.io.zstd.fopen(filename, 'a')");
- #raw("bytes = nelson.io.zstd.tobytes(fid)");
- #raw("tf = nelson.io.zstd.isavailable()");
- #raw("v = nelson.io.zstd.version()");

== Argument d'entrée

/ data: vecteur uint8, vecteur de caractères ou chaîne scalaire (le texte est compressé en UTF-8).
/ bytes: un vecteur uint8 : une ou plusieurs frames Zstandard.
/ level: niveau de compression : de 1 (rapide) à 22 (compact), valeurs négatives pour une compression plus rapide, 0 pour la valeur par défaut (3).
/ workers: 'auto' ou un entier de 0 à 256 : nombre de threads de compression. 'auto' (par défaut pour compress et compressfile) utilise les threads de calcul (voir maxNumCompThreads) quand les données font 4 Mio ou plus. Les écrivains ouverts avec fopen utilisent un seul thread, sauf si Workers est donné.
/ seekable: un logique : vrai écrit le format Zstandard seekable (par défaut : false). Seulement avec 'w'.
/ maxsize: taille décompressée maximale acceptée, en octets (par défaut : Inf).
/ maxratio: un nombre positif : des données dont la taille décompressée dépasse maxratio fois leur taille compressée provoquent une erreur (par défaut : Inf, sans limite).
/ encoding: un vecteur de caractères : encodage utilisé pour décoder les données (par défaut : 'UTF-8').
/ source, destination: chaînes : noms de fichiers. Par défaut, compressfile ajoute '.zst' et decompressfile le retire.
/ source: nom de fichier, URL http ou https (lecture seule), octets uint8 à lire, ou \[\] pour écrire en mémoire.
/ permission: 'r' (lecture, par défaut), 'w' (écriture) ou 'a' (ajout d'une nouvelle frame à un fichier).

== Argument de sortie

/ bytes, data: vecteurs ligne uint8.
/ txt: un vecteur de caractères : texte décompressé.
/ destination: un vecteur de caractères : nom du fichier écrit.
/ tf: un logique : vrai lorsque cette version dispose de la bibliothèque zstd.
/ v: une chaîne : version de la bibliothèque zstd, vide si elle n'est pas disponible.
/ fid: un identificateur de fichier pour fread, fgetl, fgets, fscanf, textscan, fwrite, fprintf, feof, ftell, fseek, frewind, fsize et fclose.

== Description

#strong[nelson.io.zstd]; compresse et décompresse des données avec Zstandard, en mémoire ou entre fichiers.

 La compression écrit une frame avec une somme de contrôle du contenu. La décompression lit toutes les frames de l'entrée, vérifie les sommes de contrôle et s'arrête sur une erreur si les données sont tronquées ou abîmées.

 #strong[decompresstext]; décode les octets décompressés en texte, comme #strong[nelson.io.zip.readtext]; pour une entrée ZIP.

 #strong[MaxSize]; protège contre des données qui se décompressent bien au-delà de la taille attendue.

 #strong[MaxCompressionRatio]; est contrôlé pendant la décompression par #strong[decompress];, #strong[decompresstext]; et #strong[decompressfile];. #strong[decompressfile]; s'arrête aussi quand la sortie dépasserait l'espace disque libre de la destination. En cas d'échec, aucun fichier de destination ne reste.

 Les fichiers sont traités par blocs : leur taille n'est pas limitée par la mémoire. La destination est écrite dans un fichier temporaire et ne remplace le fichier final qu'en cas de succès.

 Zstandard est disponible lorsque Nelson est compilé avec la bibliothèque zstd ; sinon, toutes les fonctions sauf #strong[isavailable]; et #strong[version]; provoquent une erreur.

 #strong[fopen]; ouvre des données Zstandard comme un identificateur de fichier : les fonctions de fichier habituelles les lisent ou les écrivent bloc par bloc. Un fichier .zst écrit ainsi apparaît sous son nom quand #strong[fclose]; réussit.

 #strong[tobytes]; termine un écrivain ouvert avec #strong[fopen(\[\], 'w')];, ferme son identificateur et renvoie les octets compressés.

 Le positionnement est exact. Le premier retour en arrière relit les données depuis le début. Les octets décodés sont gardés dans un fichier temporaire : les retours en arrière suivants sont rapides. #strong[fscanf]; lit directement ce cache. #strong[fsize]; lit les données une fois quand leur taille n'est pas indiquée dans l'en-tête de la frame.

 #strong[Workers]; compresse avec plusieurs threads. La sortie reste une frame Zstandard standard. Une valeur invalide provoque l'erreur Nelson:io:zstd:invalidWorkers.

 #strong[fopen(filename, 'a')]; ajoute une nouvelle frame à la fin d'un fichier .zst existant. Le fichier doit être vide, absent ou contenir des données Zstandard ; sinon l'erreur est Nelson:io:zstd:invalidData. La lecture renvoie le contenu de toutes les frames à la suite.

 #strong[fopen(filename, 'w', 'Seekable', true)]; écrit le format Zstandard seekable : des frames indépendantes de 1 Mio, suivies d'une table d'index placée dans une frame ignorable. Les données seekable sont lues en accès direct : #strong[fseek]; décode seulement la frame qui contient la position visée, et la taille est connue sans décodage. Les outils zstd habituels lisent toujours ces fichiers. #strong[Seekable]; n'est pas autorisé avec 'a' (erreur Nelson:io:zstd:seekableAppend).

 La source de #strong[fopen]; peut être une URL http ou https. Les données sont d'abord téléchargées et ne peuvent qu'être lues ; un mode d'écriture provoque l'erreur Nelson:io:urlReadOnly.

 #strong[tobytes]; sur un identificateur qui n'est pas un écrivain en mémoire provoque l'erreur Nelson:io:notMemoryWriter.


== Exemples

Compresser du texte en mémoire

``````matlab
if nelson.io.zstd.isavailable()
  text = repmat('Zstandard ', 1, 100);
  packed = nelson.io.zstd.compress(text, 'Level', 9);
  [numel(text), numel(packed)]
  isequal(nelson.io.zstd.decompresstext(packed), text)
end

``````

Compresser un fichier

``````matlab
if nelson.io.zstd.isavailable()
  source = [tempdir(), 'zstd_example.txt'];
  filewrite(source, repmat(sprintf('line\n'), 1, 1000));
  packed = nelson.io.zstd.compressfile(source)
  restored = nelson.io.zstd.decompressfile(packed, [tempdir(), 'zstd_example_restored.txt'])
end

``````

Écrire et lire des données Zstandard avec des identificateurs de fichier

``````matlab
if nelson.io.zstd.isavailable()
  fid = nelson.io.zstd.fopen([], 'w');
  fprintf(fid, 'line %d\n', 1:3);
  bytes = nelson.io.zstd.tobytes(fid);
  fid = nelson.io.zstd.fopen(bytes);
  first = fgetl(fid)
  rest = fread(fid, '*char')'
  fclose(fid);
end

``````

Ajouter des frames et écrire des données seekable

``````matlab
if nelson.io.zstd.isavailable()
  filename = [tempname(), '.zst'];
  fid = nelson.io.zstd.fopen(filename, 'w');
  fprintf(fid, 'first frame
');
  fclose(fid);
  fid = nelson.io.zstd.fopen(filename, 'a');
  fprintf(fid, 'second frame
');
  fclose(fid);
  fid = nelson.io.zstd.fopen(filename);
  txt = fread(fid, '*char')'
  fclose(fid);
  delete(filename);
  data = uint8(mod(1:3000000, 251));
  fid = nelson.io.zstd.fopen(filename, 'w', 'Seekable', true, 'Workers', 'auto');
  fwrite(fid, data);
  fclose(fid);
  fid = nelson.io.zstd.fopen(filename);
  fseek(fid, 2500000, 'bof');
  value = fread(fid, 4, 'uint8=>uint8')'
  fclose(fid);
  delete(filename);
end

``````


== Voir aussi

#nlink(<file_archiver:nelson_io_zip>)[nelson.io.zip];, #nlink(<file_archiver:nelson_io_gzip>)[nelson.io.gzip];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
  [2.0.0], [Workers, Seekable, mode 'a' et MaxCompressionRatio ajoutés],
)

// Auteur: Allan CORNET
