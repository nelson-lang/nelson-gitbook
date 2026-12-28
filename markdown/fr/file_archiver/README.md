# Fonctions d'archivage de fichiers


    
Le module File Archiver fournit des outils pour compresser et décompresser des fichiers dans Nelson.

    
Il crée et extrait des archives zip et des archives tar (simples ou compressées en gzip, zstd, xz, bzip2, lz4 ou lzma).

    
nelson.io.archive lit et extrait des archives de nombreux autres formats, comme 7z, rar, iso9660, cpio, ar, cab, lha et xar.

    
Il compresse et décompresse aussi des flux gzip et Zstandard, en mémoire ou entre fichiers.

    
Des identificateurs de fichier donnent accès aux données compressées avec les fonctions de fichier habituelles (fread, fprintf, fseek, ...).

  

## Functions

- [nelson.io.TarArchive](class_TarArchive.md) - Archive tar ouverte renvoyée par nelson.io.tar.open.
- [nelson.io.ZipArchive](class_ZipArchive.md) - Archive ZIP ouverte renvoyée par nelson.io.zip.open.
- [gunzip](gunzip.md) - Décompresser des fichiers gzip.
- [gzip](gzip.md) - Compresser des fichiers en fichiers gzip.
- [nelson.io.archive](nelson_io_archive.md) - Lit et extrait des archives de nombreux formats (7z, zip, tar, rar, iso, ...).
- [nelson.io.gzip](nelson_io_gzip.md) - Compresse et décompresse des données gzip et des fichiers .gz.
- [nelson.io.tar](nelson_io_tar.md) - Lit et écrit des entrées tar sans extraire de fichiers.
- [nelson.io.zip](nelson_io_zip.md) - Lit et écrit les entrées d'une archive ZIP sans extraire de fichiers.
- [nelson.io.zstd](nelson_io_zstd.md) - Compresse et décompresse des données Zstandard et des fichiers .zst.
- [tar](tar.md) - Archiver des fichiers dans un fichier tar.
- [untar](untar.md) - Extraire le contenu d'un fichier tar.
- [unzip](unzip.md) - Décompresser une archive zip.
- [zip](zip.md) - Compresser des fichiers dans une archive zip.

