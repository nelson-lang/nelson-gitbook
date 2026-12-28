#import "nelson_help.typ": *

= File archiver functions

The File Archiver module provides tools for compressing and decompressing files in Nelson.

 It creates and extracts zip archives and tar archives (plain or compressed with gzip, zstd, xz, bzip2, lz4 or lzma).

 nelson.io.archive reads and extracts archives of many other formats, such as 7z, rar, iso9660, cpio, ar, cab, lha and xar.

 It also compresses and decompresses gzip and Zstandard streams, in memory or between files.

 File identifiers give access to compressed data with the usual file functions (fread, fprintf, fseek, ...).

== Functions

- #nlink(<file_archiver:class_TarArchive>)[nelson.io.TarArchive]: Open tar archive returned by nelson.io.tar.open.
- #nlink(<file_archiver:class_ZipArchive>)[nelson.io.ZipArchive]: Open ZIP archive returned by nelson.io.zip.open.
- #nlink(<file_archiver:gunzip>)[gunzip]: Decompress gzip files.
- #nlink(<file_archiver:gzip>)[gzip]: Compress files into gzip files.
- #nlink(<file_archiver:nelson_io_archive>)[nelson.io.archive]: Read and extract archives of many formats (7z, zip, tar, rar, iso, ...).
- #nlink(<file_archiver:nelson_io_gzip>)[nelson.io.gzip]: Compress and decompress gzip data and .gz files.
- #nlink(<file_archiver:nelson_io_tar>)[nelson.io.tar]: Read and write tar entries without extracting files.
- #nlink(<file_archiver:nelson_io_zip>)[nelson.io.zip]: Read and write ZIP entries without extracting files.
- #nlink(<file_archiver:nelson_io_zstd>)[nelson.io.zstd]: Compress and decompress Zstandard data and .zst files.
- #nlink(<file_archiver:tar>)[tar]: Compress files into tar file.
- #nlink(<file_archiver:untar>)[untar]: Extract contents of tar file.
- #nlink(<file_archiver:unzip>)[unzip]: Decompress zip file.
- #nlink(<file_archiver:zip>)[zip]: Compress files into zip file.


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
