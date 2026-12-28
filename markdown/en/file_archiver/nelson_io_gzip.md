# nelson.io.gzip

Compress and decompress gzip data and .gz files.

## 📝 Syntax

- bytes = nelson.io.gzip.compress(data)
- bytes = nelson.io.gzip.compress(data, 'Level', level)
- data = nelson.io.gzip.decompress(bytes)
- data = nelson.io.gzip.decompress(bytes, 'MaxSize', maxsize)
- data = nelson.io.gzip.decompress(bytes, 'MaxSize', maxsize, 'MaxCompressionRatio', maxratio)
- txt = nelson.io.gzip.decompresstext(bytes)
- txt = nelson.io.gzip.decompresstext(bytes, 'Encoding', encoding, 'MaxSize', maxsize)
- txt = nelson.io.gzip.decompresstext(bytes, 'MaxCompressionRatio', maxratio)
- destination = nelson.io.gzip.compressfile(source)
- destination = nelson.io.gzip.compressfile(source, destination, 'Level', level)
- destination = nelson.io.gzip.decompressfile(source)
- destination = nelson.io.gzip.decompressfile(source, destination, 'MaxSize', maxsize)
- destination = nelson.io.gzip.decompressfile(source, destination, 'MaxSize', maxsize, 'MaxCompressionRatio', maxratio)
- fid = nelson.io.gzip.fopen(source)
- fid = nelson.io.gzip.fopen(source, 'r', encoding, 'MaxSize', maxsize)
- fid = nelson.io.gzip.fopen(filename, 'w', encoding, 'Level', level)
- fid = nelson.io.gzip.fopen(filename, 'a')
- fid = nelson.io.gzip.fopen([], 'w')
- bytes = nelson.io.gzip.tobytes(fid)
- tf = nelson.io.gzip.isavailable()
- v = nelson.io.gzip.version()

## 📥 Input argument

- data - uint8 vector, character vector or string scalar (text is compressed as UTF-8).
- bytes - a uint8 vector: one or more gzip members.
- level - compression level: 0 (no compression) to 9 (small), -1 for the zlib default (6). Default: -1.
- maxsize - largest accepted decompressed size in bytes (default: Inf).
- maxratio - a positive number: data whose decompressed size is more than maxratio times its compressed size raises an error (default: Inf, no limit).
- encoding - a character vector: text encoding used to decode or encode the data (default: 'UTF-8').
- source, destination - strings: file names. By default compressfile adds '.gz' and decompressfile removes it.
- source - for fopen: a .gz file name, uint8 bytes, or an http/https URL (read only).
- filename - a string: .gz file to write ('w') or to extend ('a').

## 📤 Output argument

- bytes, data - uint8 row vectors.
- txt - a character vector: decompressed text.
- destination - a character vector: name of the written file.
- tf - a logical: always true, gzip is part of every build.
- v - a string: version of the zlib library.
- fid - a file identifier for fread, fgetl, fgets, fscanf, textscan, fwrite, fprintf, feof, ftell, fseek, frewind and fclose.

## 📄 Description


<b>nelson.io.gzip</b> compresses and decompresses data in the gzip format (RFC 1952) with the zlib library, in memory or between files. 

Decompression checks the checksum of each member and stops with an error on truncated or damaged data. Several gzip members put one after the other are read as one stream. 

<b>decompresstext</b> decodes the decompressed bytes as text. 

<b>MaxSize</b> protects against data that expands far beyond what is expected. 

<b>MaxCompressionRatio</b> is checked while decompressing with <b>decompress</b>, <b>decompresstext</b> and <b>decompressfile</b>. <b>decompressfile</b> also stops when the output would be larger than the free disk space of the destination. When it fails, no destination file is left. 

Files are processed in blocks, so their size is not limited by memory. The destination is written to a temporary file and replaced only when the operation succeeds. 

<b>decompressfile</b> without destination removes the '.gz' extension; a source name without this extension raises the error <b>Nelson:io:gzip:destinationExpected</b>. 

<b>fopen</b> opens gzip data as a file identifier: the usual file functions read or write it block by block. A URL is downloaded to a temporary file first. A .gz file written this way appears under its name when <b>fclose</b> succeeds. 

Mode 'a' adds a new gzip member at the end of an existing .gz file: reading the file then returns the old data followed by the new data. 

<b>tobytes</b> finishes a writer opened with <b>fopen([], 'w')</b>, closes its identifier and returns the compressed bytes. 

Positioning is exact. Decoded bytes are kept in a temporary file: moving backward is slow only the first time.

## 📚 Bibliography

RFC 1952: GZIP file format specification version 4.3.

## 💡 Examples

Compress text in memory

```matlab
text = repmat('gzip ', 1, 100);
packed = nelson.io.gzip.compress(text, 'Level', 9);
[numel(text), numel(packed)]
isequal(nelson.io.gzip.decompresstext(packed), text)
nelson.io.gzip.version()

```
Compress a file and restore it

```matlab
folder = tempname();
mkdir(folder);
source = fullfile(folder, 'gzip_example.txt');
filewrite(source, repmat(sprintf('line\n'), 1, 1000));
packed = nelson.io.gzip.compressfile(source)
delete(source);
restored = nelson.io.gzip.decompressfile(packed)
rmdir(folder, 's');

```
Write, append and read a .gz file with file identifiers

```matlab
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

```
Write gzip data in memory

```matlab
fid = nelson.io.gzip.fopen([], 'w');
fprintf(fid, '%d,%g\n', [1:3; (1:3) / 10]);
bytes = nelson.io.gzip.tobytes(fid);
fid = nelson.io.gzip.fopen(bytes);
C = textscan(fid, '%d,%f')
fclose(fid);

```


## 🔗 See also

[gzip](../file_archiver/gzip.md), [gunzip](../file_archiver/gunzip.md), [nelson.io.zstd](../file_archiver/nelson_io_zstd.md), [nelson.io.tar](../file_archiver/nelson_io_tar.md), [fopen](../stream_manager/fopen.md), [fread](../stream_manager/fread.md), [textscan](../stream_manager/textscan.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version, with MaxCompressionRatio option |

<!--
## 👤 Author

Allan CORNET
-->
