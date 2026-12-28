#import "nelson_help.typ": *

= Fonctions d'archivage de fichiers

Le module File Archiver fournit des outils pour compresser et décompresser des fichiers dans Nelson.

 Il crée et extrait des archives zip et des archives tar (simples ou compressées en gzip, zstd, xz, bzip2, lz4 ou lzma).

 nelson.io.archive lit et extrait des archives de nombreux autres formats, comme 7z, rar, iso9660, cpio, ar, cab, lha et xar.

 Il compresse et décompresse aussi des flux gzip et Zstandard, en mémoire ou entre fichiers.

 Des identificateurs de fichier donnent accès aux données compressées avec les fonctions de fichier habituelles (fread, fprintf, fseek, ...).

== Functions

- #nlink(<file_archiver:class_TarArchive>)[nelson.io.TarArchive]: Archive tar ouverte renvoyée par nelson.io.tar.open.
- #nlink(<file_archiver:class_ZipArchive>)[nelson.io.ZipArchive]: Archive ZIP ouverte renvoyée par nelson.io.zip.open.
- #nlink(<file_archiver:gunzip>)[gunzip]: Décompresser des fichiers gzip.
- #nlink(<file_archiver:gzip>)[gzip]: Compresser des fichiers en fichiers gzip.
- #nlink(<file_archiver:nelson_io_archive>)[nelson.io.archive]: Lit et extrait des archives de nombreux formats (7z, zip, tar, rar, iso, ...).
- #nlink(<file_archiver:nelson_io_gzip>)[nelson.io.gzip]: Compresse et décompresse des données gzip et des fichiers .gz.
- #nlink(<file_archiver:nelson_io_tar>)[nelson.io.tar]: Lit et écrit des entrées tar sans extraire de fichiers.
- #nlink(<file_archiver:nelson_io_zip>)[nelson.io.zip]: Lit et écrit les entrées d'une archive ZIP sans extraire de fichiers.
- #nlink(<file_archiver:nelson_io_zstd>)[nelson.io.zstd]: Compresse et décompresse des données Zstandard et des fichiers .zst.
- #nlink(<file_archiver:tar>)[tar]: Archiver des fichiers dans un fichier tar.
- #nlink(<file_archiver:untar>)[untar]: Extraire le contenu d'un fichier tar.
- #nlink(<file_archiver:unzip>)[unzip]: Décompresser une archive zip.
- #nlink(<file_archiver:zip>)[zip]: Compresser des fichiers dans une archive zip.


#nested[
#pagebreak(weak: true)
#include "class_TarArchive.typ"
#pagebreak(weak: true)
#include "class_ZipArchive.typ"
#pagebreak(weak: true)
#include "gunzip.typ"
#pagebreak(weak: true)
#include "gzip.typ"
#pagebreak(weak: true)
#include "nelson_io_archive.typ"
#pagebreak(weak: true)
#include "nelson_io_gzip.typ"
#pagebreak(weak: true)
#include "nelson_io_tar.typ"
#pagebreak(weak: true)
#include "nelson_io_zip.typ"
#pagebreak(weak: true)
#include "nelson_io_zstd.typ"
#pagebreak(weak: true)
#include "tar.typ"
#pagebreak(weak: true)
#include "untar.typ"
#pagebreak(weak: true)
#include "unzip.typ"
#pagebreak(weak: true)
#include "zip.typ"
]
