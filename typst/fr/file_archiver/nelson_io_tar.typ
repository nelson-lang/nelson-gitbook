#import "nelson_help.typ": *

= nelson.io.tar <file_archiver:nelson_io_tar>

Lit et écrit des entrées tar sans extraire de fichiers.

== Syntaxe

- #raw("t = nelson.io.tar.open(source)");
- #raw("t = nelson.io.tar.open(filename, 'w')");
- #raw("t = nelson.io.tar.open(filename, 'w', 'Compression', compression, 'Level', level)");
- #raw("t = nelson.io.tar.open([], 'w')");
- #raw("t = nelson.io.tar.open([], 'w', 'Compression', compression, 'Level', level)");
- #raw("T = nelson.io.tar.entries(t)");
- #raw("data = nelson.io.tar.read(t, name)");
- #raw("data = nelson.io.tar.read(t, name, 'MaxSize', maxsize)");
- #raw("txt = nelson.io.tar.readtext(t, name)");
- #raw("txt = nelson.io.tar.readtext(t, name, 'Encoding', encoding, 'MaxSize', maxsize)");
- #raw("nelson.io.tar.write(t, name, data)");
- #raw("nelson.io.tar.write(t, name, data, 'Modified', when)");
- #raw("names = nelson.io.tar.add(t, path)");
- #raw("names = nelson.io.tar.add(t, path, entryname)");
- #raw("fid = nelson.io.tar.fopen(t, name)");
- #raw("fid = nelson.io.tar.fopen(t, name, permission)");
- #raw("fid = nelson.io.tar.fopen(t, name, 'r', encoding, 'MaxSize', maxsize)");
- #raw("filenames = nelson.io.tar.extract(t)");
- #raw("filenames = nelson.io.tar.extract(t, outputfolder)");
- #raw("filenames = nelson.io.tar.extract(t, outputfolder, 'MaxExtractedSize', maxextractedsize, 'MaxCompressionRatio', maxratio)");
- #raw("bytes = nelson.io.tar.tobytes(t)");
- #raw("nelson.io.tar.close(t)");
- #raw("names = nelson.io.tar.compressions()");

== Argument d'entrée

/ source: archive à lire : un nom de fichier (.tar, .tar.gz, .tgz, .tar.zst, .tar.xz, .tar.bz2, ...), un vecteur uint8 contenant les octets d'une archive, ou une URL http\/https.
/ filename: une chaîne : fichier tar à créer (remplacé s'il existe).
/ compression: 'auto' (par défaut), 'none', 'gzip', 'zstd', 'xz', 'bzip2', 'lz4' ou 'lzma'. Avec 'auto', un nom de fichier choisit la compression d'après son extension : .tar.gz ou .tgz, .tar.zst ou .tzst, .tar.xz ou .txz, .tar.bz2, .tbz2 ou .tbz, .tar.lz4, .tar.lzma ou .tlz ; tout autre nom et une archive en mémoire ne sont pas compressés. Un nom inconnu lève #strong[Nelson:io:tar:unknownCompression];.
/ level: niveau de compression : de 0 à 9 pour gzip, xz et lzma, de 1 à 9 pour bzip2 et lz4, de 1 à 22 pour zstd, -1 pour la valeur par défaut de la méthode (par défaut : -1). Un niveau incorrect lève #strong[Nelson:io:tar:invalidLevel];.
/ t: un objet nelson.io.TarArchive.
/ name, entryname: une chaîne : nom de l'entrée dans l'archive, avec '\/' comme séparateur de dossiers.
/ data: vecteur uint8, vecteur de caractères ou chaîne scalaire (le texte est stocké en UTF-8).
/ when: un datetime : date de modification enregistrée pour l'entrée (par défaut : maintenant).
/ path: une chaîne : fichier, ou dossier ajouté avec tout son contenu.
/ permission: 'r' (lecture, par défaut) ou 'w' (écriture d'une nouvelle entrée).
/ maxsize: taille maximale acceptée pour une entrée, en octets (par défaut : Inf).
/ encoding: un vecteur de caractères : encodage utilisé pour décoder l'entrée (par défaut : 'UTF-8').
/ outputfolder: une chaîne : dossier de destination de extract (par défaut : dossier courant).
/ maxextractedsize: un entier positif ou nul : nombre total maximal d'octets que extract peut écrire (par défaut : Inf, sans limite).
/ maxratio: un nombre strictement positif : rapport maximal entre la taille des fichiers et celle de l'archive (par défaut : Inf, sans limite).

== Argument de sortie

/ t: un objet handle #strong[nelson.io.TarArchive];.
/ T: une table avec les variables Name, Size, Modified, Mode, IsFolder et IsLink.
/ data, bytes: vecteurs ligne uint8.
/ txt: un vecteur ligne de caractères.
/ names: pour add : noms des entrées ajoutées, les dossiers se terminent par '\/'. Pour compressions : une colonne de chaînes avec "none", "gzip" et "zstd" quand il est disponible.
/ filenames: noms des fichiers et dossiers extraits.
/ fid: un identificateur de fichier pour fread, fgetl, fgets, fscanf, textscan, fwrite, fprintf, feof, ftell, fseek, frewind et fclose.

== Description

#strong[nelson.io.tar]; lit, écrit et inspecte des archives tar entrée par entrée, sur disque ou en mémoire, sans les extraire dans des fichiers.

 Une archive est écrite et lue simple ou compressée en gzip, zstd, xz, bzip2, lz4 ou lzma. En lecture, la compression est détectée d'après le contenu, pas d'après le nom. Une URL est d'abord téléchargée dans un fichier temporaire et ne peut être que lue.

 zstd et xz compressent sur plusieurs threads (voir maxNumCompThreads). La sortie gzip n'a pas de date dans son en-tête : les mêmes entrées donnent la même archive.

 Les archives sont écrites au format ustar. Des en-têtes pax sont ajoutés pour les noms longs ou non ASCII et pour les entrées de plus de 8 Gio. Les noms longs GNU sont aussi lus.

 #strong[add]; ajoute un fichier, ou un dossier avec tout son contenu, et renvoie les noms des nouvelles entrées.

 #strong[fopen]; ouvre une entrée comme un identificateur de fichier. En écriture, les données sont conservées dans un fichier temporaire et ajoutées à l'archive à l'appel de #strong[fclose];.

 #strong[extract]; écrit toutes les entrées sous le dossier de destination et restaure les dates. Les droits d'exécution des entrées sont conservés (le umask est appliqué), sauf sous Windows.

 Les noms d'entrées dangereux comme '..\/x' sont refusés, et rien n'est écrit à travers un lien symbolique. Sous Linux et macOS, un lien symbolique n'est restauré que si sa cible reste dans le dossier de destination. Les autres liens symboliques, les liens physiques et tous les liens sous Windows sont ignorés et ne figurent pas dans les noms renvoyés.

 #strong[extract]; accepte 'MaxExtractedSize' et 'MaxCompressionRatio' comme #strong[untar]; : les tailles des en-têtes tar sont comparées à ces limites et à l'espace disque libre avant toute écriture.

 Ctrl+C arrête une compression ou une extraction et supprime l'archive partielle ou le fichier en cours d'écriture.

 Un écrivain doit être fermé pour être complet. #strong[tobytes]; ferme un écrivain en mémoire et renvoie ses octets.

 Les fonctions sont aussi des méthodes de #strong[nelson.io.TarArchive]; : #strong[t.read(name)]; équivaut à #strong[nelson.io.tar.read(t, name)];.


== Exemples

Écrire et lire une archive en mémoire

``````matlab
t = nelson.io.tar.open([], 'w', 'Compression', 'gzip');
nelson.io.tar.write(t, 'notes/hello.txt', 'Hello tar');
nelson.io.tar.write(t, 'data.bin', uint8(1:100));
bytes = nelson.io.tar.tobytes(t);
r = nelson.io.tar.open(bytes);
r.Compression
nelson.io.tar.entries(r)
nelson.io.tar.readtext(r, 'notes/hello.txt')
nelson.io.tar.close(r);

``````

Archiver un dossier dans un fichier .tar.gz, puis l'extraire

``````matlab
folder = tempname();
mkdir(fullfile(folder, 'data'));
filewrite(fullfile(folder, 'data', 'a.txt'), 'first file');
filewrite(fullfile(folder, 'data', 'b.txt'), 'second file');
filename = fullfile(folder, 'data.tar.gz');
t = nelson.io.tar.open(filename, 'w');
names = nelson.io.tar.add(t, fullfile(folder, 'data'))
nelson.io.tar.close(t);
r = nelson.io.tar.open(filename);
filenames = nelson.io.tar.extract(r, fullfile(folder, 'out'))
nelson.io.tar.close(r);
rmdir(folder, 's');

``````

Lire et écrire des entrées avec des identificateurs de fichier

``````matlab
t = nelson.io.tar.open([], 'w');
fid = nelson.io.tar.fopen(t, 'table.csv', 'w');
fprintf(fid, '%d,%g\n', [1:3; (1:3) / 10]);
fclose(fid);
r = nelson.io.tar.open(nelson.io.tar.tobytes(t));
fid = nelson.io.tar.fopen(r, 'table.csv');
C = textscan(fid, '%d,%f')
fclose(fid);
nelson.io.tar.close(r);
nelson.io.tar.compressions()

``````


== Voir aussi

#nlink(<file_archiver:class_TarArchive>)[nelson.io.TarArchive];, #nlink(<file_archiver:tar>)[tar];, #nlink(<file_archiver:untar>)[untar];, #nlink(<file_archiver:nelson_io_gzip>)[nelson.io.gzip];, #nlink(<file_archiver:nelson_io_zstd>)[nelson.io.zstd];, #nlink(<file_archiver:nelson_io_zip>)[nelson.io.zip];, #nlink(<stream_manager:textscan>)[textscan];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
