# File archiver functions


    
The File Archiver module provides tools for compressing and decompressing files in Nelson.

    
It creates and extracts zip archives and tar archives (plain or compressed with gzip, zstd, xz, bzip2, lz4 or lzma).

    
nelson.io.archive reads and extracts archives of many other formats, such as 7z, rar, iso9660, cpio, ar, cab, lha and xar.

    
It also compresses and decompresses gzip and Zstandard streams, in memory or between files.

    
File identifiers give access to compressed data with the usual file functions (fread, fprintf, fseek, ...).

  

## Functions

- [nelson.io.TarArchive](class_TarArchive.md) - Open tar archive returned by nelson.io.tar.open.
- [nelson.io.ZipArchive](class_ZipArchive.md) - Open ZIP archive returned by nelson.io.zip.open.
- [gunzip](gunzip.md) - Decompress gzip files.
- [gzip](gzip.md) - Compress files into gzip files.
- [nelson.io.archive](nelson_io_archive.md) - Read and extract archives of many formats (7z, zip, tar, rar, iso, ...).
- [nelson.io.gzip](nelson_io_gzip.md) - Compress and decompress gzip data and .gz files.
- [nelson.io.tar](nelson_io_tar.md) - Read and write tar entries without extracting files.
- [nelson.io.zip](nelson_io_zip.md) - Read and write ZIP entries without extracting files.
- [nelson.io.zstd](nelson_io_zstd.md) - Compress and decompress Zstandard data and .zst files.
- [tar](tar.md) - Compress files into tar file.
- [untar](untar.md) - Extract contents of tar file.
- [unzip](unzip.md) - Decompress zip file.
- [zip](zip.md) - Compress files into zip file.

