# nelson.io.archive

Lit et extrait des archives de nombreux formats (7z, zip, tar, rar, iso, ...).

## 📝 Syntaxe

- a = nelson.io.archive.open(source)
- a = nelson.io.archive.open(source, 'Password', password)
- T = a.entries()
- data = a.read(name)
- data = a.read(name, 'MaxSize', maxsize)
- txt = a.readtext(name)
- txt = a.readtext(name, 'Encoding', encoding, 'MaxSize', maxsize)
- fid = a.fopen(name)
- filenames = a.extract()
- filenames = a.extract(outputfolder)
- filenames = a.extract(outputfolder, 'MaxExtractedSize', maxextractedsize, 'MaxCompressionRatio', maxratio)
- a.close()
- filenames = nelson.io.archive.extract(source)
- filenames = nelson.io.archive.extract(source, outputfolder)
- filenames = nelson.io.archive.extract(source, outputfolder, 'Password', password, 'MaxExtractedSize', maxextractedsize, 'MaxCompressionRatio', maxratio)

## 📥 Argument d'entrée

- source - archive à lire : un nom de fichier, une URL http/https (téléchargée d'abord) ou un vecteur uint8 contenant les octets d'une archive.
- password - un vecteur de caractères ou une chaîne scalaire : mot de passe des entrées ZIP chiffrées (par défaut : '').
- name - une chaîne : nom de l'entrée dans l'archive, avec '/' comme séparateur de dossiers.
- maxsize - taille maximale acceptée pour une entrée, en octets (par défaut : Inf).
- encoding - un vecteur de caractères : encodage utilisé pour décoder l'entrée (par défaut : 'UTF-8').
- outputfolder - une chaîne : dossier de destination (par défaut : dossier courant).
- maxextractedsize - un entier positif ou nul : nombre total maximal d'octets que l'extraction peut écrire (par défaut : Inf, sans limite).
- maxratio - un nombre strictement positif : rapport maximal entre la taille des fichiers et celle de l'archive (par défaut : Inf, sans limite).

## 📤 Argument de sortie

- a - un objet handle <b>nelson.io.Archive</b>.
- T - une table avec les variables Name, Size, Modified, Mode, IsFolder, IsLink et Encrypted.
- data - un vecteur ligne uint8.
- txt - un vecteur ligne de caractères.
- fid - un identificateur de fichier en lecture seule pour fread, fgetl, fgets, fscanf, textscan, feof, ftell, fseek, frewind et fclose.
- filenames - noms des fichiers et dossiers extraits.

## 📄 Description


<b>nelson.io.archive.open</b> ouvre une archive en lecture, quel que soit son format : 7z, zip, tar (simple ou compressée), rar, rar5, iso9660, cpio, ar, cab, lha et xar. Le format est reconnu d'après le contenu, pas d'après le nom. 

L'objet <b>nelson.io.Archive</b> renvoyé a les propriétés en lecture seule <b>Source</b>, <b>Format</b> (nom du format reconnu, par exemple "7-Zip" ou "POSIX ustar format"), <b>Compression</b> ("none", "gzip", ...) et <b>IsOpen</b>. 

Méthodes : <b>entries</b> liste les entrées, <b>read</b> et <b>readtext</b> renvoient le contenu d'une entrée, <b>fopen</b> ouvre une entrée comme un identificateur de fichier en lecture seule, <b>extract</b> écrit toutes les entrées dans un dossier et <b>close</b> ferme l'archive. 

<b>nelson.io.archive.extract</b> ouvre, extrait et ferme une archive en un seul appel. 

Les entrées ZIP chiffrées (chiffrement WinZip AES ou traditionnel) sont déchiffrées avec 'Password'. Les entrées 7z et rar chiffrées sont listées (Encrypted vaut true) mais leurs données ne peuvent pas être déchiffrées : l'erreur <b>Nelson:io:archive:unsupportedEncryption</b> est levée. 

La lecture d'une entrée chiffrée sans mot de passe lève <b>Nelson:io:archive:encryptedEntry</b>, et un mauvais mot de passe lève <b>Nelson:io:archive:wrongPassword</b>. Une source qui n'est pas une archive prise en charge lève <b>Nelson:io:archive:unknownFormat</b>. 

L'extraction contrôle 'MaxExtractedSize' et 'MaxCompressionRatio' comme <b>untar</b>. Les noms dangereux comme '../x' sont refusés, et rien n'est écrit à travers un lien symbolique. Sous Linux et macOS, un lien symbolique n'est restauré que si sa cible reste dans le dossier de destination. Les autres liens symboliques, les liens physiques et tous les liens sous Windows sont ignorés et ne figurent pas dans les noms renvoyés. Les dates sont restaurées, et les droits d'exécution sont conservés (umask appliqué), sauf sous Windows. 

Ctrl+C arrête une extraction et supprime le fichier en cours d'écriture. 

L'écriture n'est pas prise en charge : utilisez <b>nelson.io.zip</b> ou <b>nelson.io.tar</b> pour créer des archives.

## 💡 Exemple

Lire et extraire une archive .tar.xz

```matlab
folder = [tempdir(), createGUID()];
mkdir(folder);
filename = fullfile(folder, 'data.tar.xz');
t = nelson.io.tar.open(filename, 'w');
t.write('notes/hello.txt', 'Hello archive');
t.write('data.bin', uint8(1:100));
t.close();
a = nelson.io.archive.open(filename);
a.Format
a.Compression
T = a.entries()
a.readtext('notes/hello.txt')
filenames = a.extract(fullfile(folder, 'out'))
a.close();
filenames = nelson.io.archive.extract(filename, fullfile(folder, 'out2'))
rmdir(folder, 's');

```


## 🔗 Voir aussi

[nelson.io.tar](../file_archiver/nelson_io_tar.md), [nelson.io.zip](../file_archiver/nelson_io_zip.md), [untar](../file_archiver/untar.md), [unzip](../file_archiver/unzip.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
