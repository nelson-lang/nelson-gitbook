# untar

Extraire le contenu d'un fichier tar.

## 📝 Syntaxe

- filenames = untar(tarfilename)
- filenames = untar(tarfilename, outputfolder)
- filenames = untar(tarfilename, outputfolder, 'MaxExtractedSize', maxextractedsize)
- filenames = untar(tarfilename, outputfolder, 'MaxCompressionRatio', maxratio)
- filenames = untar(tarfilename, Name, Value)

## 📥 Argument d'entrée

- tarfilename - une chaîne : nom du fichier d'archive tar ou URL http/https.
- outputfolder - un vecteur de caractères ou une chaîne : dossier de destination (par défaut : dossier courant).
- maxextractedsize - un entier positif ou nul : nombre total maximal d'octets que l'extraction peut écrire (par défaut : Inf, sans limite).
- maxratio - un nombre positif : l'extraction est refusée quand la taille totale des fichiers dépasse maxratio fois la taille du fichier d'archive (par défaut : Inf, sans limite).

## 📤 Argument de sortie

- filenames - un tableau de cellules de vecteurs de caractères : noms des fichiers et dossiers écrits.

## 📄 Description


<b>untar</b> extrait le contenu d'une archive tar. 

Les archives simples et les archives compressées en gzip, zstd, xz, bzip2, lz4 ou lzma sont acceptées : la compression est détectée d'après le contenu, pas d'après le nom. 

Une URL est d'abord téléchargée dans un fichier temporaire, supprimé après l'extraction. 

Protection contre les bombes de décompression : <b>MaxExtractedSize</b> limite la taille totale écrite (erreur <b>Nelson:file\_archiver:extractedSizeLimit</b>) et <b>MaxCompressionRatio</b> limite la taille totale des fichiers par rapport à la taille du fichier d'archive compressé (erreur <b>Nelson:file\_archiver:compressionRatioLimit</b>). Une extraction plus grande que l'espace disque libre de la destination est refusée (erreur <b>Nelson:file\_archiver:notEnoughSpace</b>). Ces contrôles ont lieu avant toute écriture. 

Les noms d'entrées dangereux comme '../x' sont refusés, et rien n'est écrit à travers un lien symbolique. Sous Linux et macOS, un lien symbolique n'est restauré que si sa cible reste dans le dossier de destination. Les autres liens symboliques, les liens physiques et tous les liens sous Windows sont ignorés et ne figurent pas dans les noms renvoyés. 

Les dates sont restaurées. Les droits d'exécution des entrées sont conservés (le umask est appliqué), sauf sous Windows. 

Ctrl+C arrête l'extraction et supprime le fichier en cours d'écriture.

## 💡 Exemple



```matlab
folder = tempname();
mkdir(fullfile(folder, 'data'));
filewrite(fullfile(folder, 'data', 'a.txt'), 'first file');
tarfilename = fullfile(folder, 'data.tar.zst');
tar(tarfilename, 'data', folder);
filenames = untar(tarfilename, fullfile(folder, 'out'))
rmdir(folder, 's');

```


## 🔗 Voir aussi

[tar](../file_archiver/tar.md), [nelson.io.tar](../file_archiver/nelson_io_tar.md), [gunzip](../file_archiver/gunzip.md), [unzip](../file_archiver/unzip.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale, avec les options MaxExtractedSize et MaxCompressionRatio |

<!--
## 👤 Auteur

Allan CORNET
-->
