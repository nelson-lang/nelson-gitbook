# nelson.io.zip

Lit et écrit les entrées d'une archive ZIP sans extraire de fichiers.

## 📝 Syntaxe

- z = nelson.io.zip.open(filename)
- z = nelson.io.zip.open(filename, mode)
- z = nelson.io.zip.open(filename, mode, 'Compression', method, 'Level', level)
- z = nelson.io.zip.open(filename, 'r', 'Password', password)
- z = nelson.io.zip.open(filename, mode, 'Password', password, 'Encryption', encryption)
- z = nelson.io.zip.open(url)
- z = nelson.io.zip.open(bytes)
- z = nelson.io.zip.open([], 'w')
- T = nelson.io.zip.entries(z)
- data = nelson.io.zip.read(z, name)
- data = nelson.io.zip.read(z, name, 'MaxSize', maxsize)
- txt = nelson.io.zip.readtext(z, name)
- txt = nelson.io.zip.readtext(z, name, 'Encoding', encoding, 'MaxSize', maxsize)
- nelson.io.zip.write(z, name, data)
- nelson.io.zip.write(z, name, data, 'Compression', method, 'Level', level, 'Modified', when)
- names = nelson.io.zip.add(z, path)
- names = nelson.io.zip.add(z, path, entryname)
- fid = nelson.io.zip.fopen(z, name)
- fid = nelson.io.zip.fopen(z, name, permission, encoding)
- fid = nelson.io.zip.fopen(z, name, 'r', encoding, 'MaxSize', maxsize)
- fid = nelson.io.zip.fopen(z, name, 'w', encoding, 'Compression', method, 'Level', level, 'Modified', when)
- bytes = nelson.io.zip.tobytes(z)
- nelson.io.zip.close(z)
- methods = nelson.io.zip.compressions()
- nelson.io.zip.remove(filename, names)
- nelson.io.zip.rename(filename, oldnames, newnames)

## 📥 Argument d'entrée

- filename - une chaîne : nom du fichier ZIP.
- mode - 'r' (lecture, par défaut), 'w' (nouvelle archive, remplace le fichier), 'a' (ajout d'entrées à une archive existante) ou 'x' (nouvelle archive, le fichier ne doit pas exister).
- password - un vecteur de caractères ou une chaîne : mot de passe pour lire les entrées chiffrées (mode 'r') ou pour chiffrer les fichiers écrits (modes 'w', 'a' et 'x').
- encryption - 'aes256' (par défaut), 'aes128' (WinZip AES) ou 'zipcrypto' (chiffrement traditionnel, faible, seulement pour d'anciens outils). Les archives chiffrées en 'aes192' peuvent être lues, mais pas écrites.
- url - une chaîne : URL http ou https d'une archive ZIP, ouverte en mode 'r'.
- bytes - un vecteur uint8 : octets d'une archive ZIP en mémoire.
- z - un objet nelson.io.ZipArchive.
- name, entryname - une chaîne : nom de l'entrée dans l'archive, avec '/' comme séparateur de dossiers.
- data - vecteur uint8, vecteur de caractères ou chaîne scalaire (le texte est stocké en UTF-8).
- path - une chaîne : fichier, ou dossier ajouté avec ses fichiers et ses sous-dossiers vides.
- method - 'deflate' (par défaut), 'store', 'zstd', 'xz', 'bzip2' ou 'lzma'.
- level - niveau de compression de 0 à 9 pour toutes les méthodes (6 par défaut pour deflate). Le niveau 0 stocke les données. Un seul niveau est utilisé pour toute l'archive.
- when - un datetime : date de modification enregistrée pour l'entrée (par défaut : maintenant).
- maxsize - taille d'entrée maximale acceptée, en octets (par défaut : Inf). Une entrée plus grande est refusée avant la décompression.
- encoding - un vecteur de caractères : encodage utilisé pour décoder l'entrée (par défaut : 'UTF-8').
- names, oldnames, newnames - tableaux de chaînes de noms d'entrées.
- permission - 'r' (lecture, par défaut) ou 'w' (écriture d'une nouvelle entrée ou de données .zst).

## 📤 Argument de sortie

- T - une table avec les variables Name, Size, CompressedSize, Compression, Modified, IsFolder, CRC32 et Encrypted.
- data - un vecteur ligne uint8.
- txt - un vecteur ligne de caractères.
- methods - un tableau de chaînes : méthodes de compression disponibles dans cette version.
- fid - un identificateur de fichier pour fread, fgetl, fgets, fscanf, textscan, fwrite, fprintf, feof, ftell, fseek, frewind, fsize et fclose.

## 📄 Description


<b>nelson.io.zip</b> lit, écrit et inspecte les archives ZIP entrée par entrée, sur disque ou en mémoire, sans les extraire dans des fichiers. 

Les entrées stockées ou compressées en deflate, zstd, xz, bzip2 ou lzma sont lues de façon transparente. Toute autre méthode de compression (par exemple deflate64) provoque une erreur qui indique la méthode et l'entrée. La lecture vérifie la taille et la somme de contrôle de chaque entrée. <b>MaxSize</b> protège contre des entrées qui se décompressent bien au-delà de la taille attendue. 

Les entrées chiffrées (WinZip AES avec des clés de 128, 192 ou 256 bits, ou chiffrement PKWARE traditionnel) se lisent avec le <b>Password</b> donné à l'ouverture ; la variable <b>Encrypted</b> de <b>entries</b> indique lesquelles le sont. Le mot de passe est utilisé en texte UTF-8. Un mauvais mot de passe lève une erreur, et une entrée AES modifiée échoue au contrôle de son code d'authentification quand elle a été lue jusqu'au bout. 

Une archive ouverte avec le mode 'w', 'a' ou 'x' et un <b>Password</b> chiffre les fichiers écrits ensuite par <b>write</b>, <b>add</b> et <b>fopen</b>. <b>Encryption</b> choisit la méthode : 'aes256' (par défaut), 'aes128' ou 'zipcrypto'. 'zipcrypto' est faible : utilisez-le seulement pour d'anciens outils. Les archives chiffrées en 'aes192' sont lues, mais écrire avec 'aes192' lève l'erreur Nelson:io:zip:invalidArgument. Les dossiers ne sont pas chiffrés. <b>Encryption</b> sans <b>Password</b>, ou en mode 'r', lève l'erreur Nelson:io:zip:encryptionNeedsPassword. Une méthode inconnue lève l'erreur Nelson:io:zip:unknownEncryption. Un mot de passe qui n'est pas du texte lève l'erreur Nelson:io:zip:invalidTextOption. 

<b>open</b> accepte aussi une URL http ou https en mode 'r'. L'archive est téléchargée dans un fichier temporaire, supprimé par <b>close</b>. 

<b>add</b> compresse les fichiers d'un dossier l'un après l'autre et les écrit dans l'ordre. 

Les nouvelles entrées utilisent deflate, sauf si <b>Compression</b> est donnée pour l'archive (à l'ouverture) ou pour une entrée. <b>nelson.io.zip.compressions</b> liste les méthodes de la version en cours. Dans la version WebAssembly, seules store et deflate sont disponibles, et 'zipcrypto' est la seule méthode de chiffrement. 

Le niveau de compression s'applique à toute l'archive : le premier fichier écrit le fixe. Une entrée suivante qui demande un autre niveau lève l'erreur Nelson:io:zip:invalidArgument. Si besoin, donnez le niveau une seule fois, à l'ouverture : <b>nelson.io.zip.open(filename, 'w', 'Level', 9)</b>. 

Les fichiers de plus de 4 Go et les archives de plus de 65535 entrées sont écrits au format ZIP64. 

Une archive ouverte en écriture doit être fermée pour être complète : <b>close</b> écrit le répertoire central. <b>tobytes</b> ferme une archive en mémoire ouverte en écriture et renvoie ses octets. 

<b>remove</b> et <b>rename</b> réécrivent un fichier ZIP : les entrées conservées sont décompressées puis compressées à nouveau. Elles ne peuvent pas conserver d'entrées chiffrées (erreur). Un nom terminé par '/', ou un nom qui ne correspond à aucune entrée mais sert de dossier, s'applique à toutes les entrées de ce dossier : <b>rename(f, 'old', 'new')</b> transforme 'old/a.txt' en 'new/a.txt'. 

Une archive ouverte avec le mode 'a' connaît ses entrées existantes : <b>entries</b> les liste, et <b>write</b> ou <b>add</b> refusent un nom déjà présent. L'archive est écrite à nouveau : les entrées existantes sont décompressées puis compressées à nouveau dans un fichier temporaire, qui remplace le fichier d'origine à la fermeture. Une archive qui contient des entrées chiffrées ne peut pas être ouverte en mode 'a' (erreur Nelson:io:zip:invalidArgument). 

Les fonctions sont aussi des méthodes de <b>nelson.io.ZipArchive</b> : <b>z.read(name)</b> équivaut à <b>nelson.io.zip.read(z, name)</b>. 

<b>fopen</b> ouvre une entrée comme un identificateur de fichier : les fonctions de fichier habituelles la lisent ou l'écrivent bloc par bloc, sans la charger en mémoire. <b>fclose</b> vérifie la somme de contrôle d'une entrée lue et termine une entrée écrite. 

Le positionnement est exact. Avancer décompresse en sautant les données ; reculer dans une entrée compressée la relit depuis le début, ce qui est lent pour les grosses entrées. 

Plusieurs entrées peuvent être lues en même temps. Une seule entrée à la fois est écrite : tant que son identificateur n'est pas fermé, <b>write</b>, <b>add</b>, un autre <b>fopen</b> en écriture et <b>close</b> provoquent une erreur. Supprimer l'objet archive le ferme quand cette entrée se termine, et fclose('all') termine l'entrée.

## 💡 Exemples

Écrire et lire une archive en mémoire

```matlab
z = nelson.io.zip.open([], 'w');
z.write('notes/hello.txt', 'Hello ZIP');
z.write('data.bin', uint8(1:100), 'Compression', 'store');
bytes = nelson.io.zip.tobytes(z);
r = nelson.io.zip.open(bytes);
nelson.io.zip.entries(r)
nelson.io.zip.readtext(r, 'notes/hello.txt')
nelson.io.zip.close(r);

```
Créer un fichier d'archive, puis y ajouter une entrée

```matlab
filename = [tempdir(), 'nelson_io_zip_example.zip'];
z = nelson.io.zip.open(filename, 'w');
nelson.io.zip.add(z, [modulepath('file_archiver'), '/etc/startup.m']);
nelson.io.zip.close(z);
z = nelson.io.zip.open(filename, 'a');
z.write('readme.txt', "appended");
z.close();
r = nelson.io.zip.open(filename);
r.entries().Name
r.close();

```
Lire et écrire des entrées avec des identificateurs de fichier

```matlab
z = nelson.io.zip.open([], 'w');
fid = z.fopen('table.csv', 'w');
fprintf(fid, '%d,%g\n', [1:3; (1:3) / 10]);
fclose(fid);
r = nelson.io.zip.open(z.tobytes());
fid = r.fopen('table.csv');
C = textscan(fid, '%d,%f')
fclose(fid);
r.close();

```
Écrire et lire une archive chiffrée

```matlab
filename = [tempname(), '.zip'];
z = nelson.io.zip.open(filename, 'w', 'Password', 'secret', 'Encryption', 'aes256');
z.Encryption
z.write('notes/private.txt', 'Hidden text');
z.close();
r = nelson.io.zip.open(filename, 'r', 'Password', 'secret');
r.entries().Encrypted
r.readtext('notes/private.txt')
r.close();
delete(filename);

```


## 🔗 Voir aussi

[zip](../file_archiver/zip.md), [unzip](../file_archiver/unzip.md), [nelson.io.zstd](../file_archiver/nelson_io_zstd.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |
| 2.0.0   | chiffrement en écriture, source URL, compression xz, bzip2 et lzma ajoutés |

<!--
## 👤 Auteur

Allan CORNET
-->
