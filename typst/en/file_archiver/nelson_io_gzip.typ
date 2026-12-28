#import "nelson_help.typ": *

= nelson.io.gzip <file_archiver:nelson_io_gzip>

Compress and decompress gzip data and .gz files.

== Syntax

- #raw("bytes = nelson.io.gzip.compress(data)");
- #raw("bytes = nelson.io.gzip.compress(data, 'Level', level)");
- #raw("data = nelson.io.gzip.decompress(bytes)");
- #raw("data = nelson.io.gzip.decompress(bytes, 'MaxSize', maxsize)");
- #raw("data = nelson.io.gzip.decompress(bytes, 'MaxSize', maxsize, 'MaxCompressionRatio', maxratio)");
- #raw("txt = nelson.io.gzip.decompresstext(bytes)");
- #raw("txt = nelson.io.gzip.decompresstext(bytes, 'Encoding', encoding, 'MaxSize', maxsize)");
- #raw("txt = nelson.io.gzip.decompresstext(bytes, 'MaxCompressionRatio', maxratio)");
- #raw("destination = nelson.io.gzip.compressfile(source)");
- #raw("destination = nelson.io.gzip.compressfile(source, destination, 'Level', level)");
- #raw("destination = nelson.io.gzip.decompressfile(source)");
- #raw("destination = nelson.io.gzip.decompressfile(source, destination, 'MaxSize', maxsize)");
- #raw("destination = nelson.io.gzip.decompressfile(source, destination, 'MaxSize', maxsize, 'MaxCompressionRatio', maxratio)");
- #raw("fid = nelson.io.gzip.fopen(source)");
- #raw("fid = nelson.io.gzip.fopen(source, 'r', encoding, 'MaxSize', maxsize)");
- #raw("fid = nelson.io.gzip.fopen(filename, 'w', encoding, 'Level', level)");
- #raw("fid = nelson.io.gzip.fopen(filename, 'a')");
- #raw("fid = nelson.io.gzip.fopen([], 'w')");
- #raw("bytes = nelson.io.gzip.tobytes(fid)");
- #raw("tf = nelson.io.gzip.isavailable()");
- #raw("v = nelson.io.gzip.version()");

== Input argument

/ data: uint8 vector, character vector or string scalar (text is compressed as UTF-8).
/ bytes: a uint8 vector: one or more gzip members.
/ level: compression level: 0 (no compression) to 9 (small), -1 for the zlib default (6). Default: -1.
/ maxsize: largest accepted decompressed size in bytes (default: Inf).
/ maxratio: a positive number: data whose decompressed size is more than maxratio times its compressed size raises an error (default: Inf, no limit).
/ encoding: a character vector: text encoding used to decode or encode the data (default: 'UTF-8').
/ source, destination: strings: file names. By default compressfile adds '.gz' and decompressfile removes it.
/ source: for fopen: a .gz file name, uint8 bytes, or an http\/https URL (read only).
/ filename: a string: .gz file to write ('w') or to extend ('a').

== Output argument

/ bytes, data: uint8 row vectors.
/ txt: a character vector: decompressed text.
/ destination: a character vector: name of the written file.
/ tf: a logical: always true, gzip is part of every build.
/ v: a string: version of the zlib library.
/ fid: a file identifier for fread, fgetl, fgets, fscanf, textscan, fwrite, fprintf, feof, ftell, fseek, frewind and fclose.

== Description

#strong[nelson.io.gzip]; compresses and decompresses data in the gzip format (RFC 1952) with the zlib library, in memory or between files.

 Decompression checks the checksum of each member and stops with an error on truncated or damaged data. Several gzip members put one after the other are read as one stream.

 #strong[decompresstext]; decodes the decompressed bytes as text.

 #strong[MaxSize]; protects against data that expands far beyond what is expected.

 #strong[MaxCompressionRatio]; is checked while decompressing with #strong[decompress];, #strong[decompresstext]; and #strong[decompressfile];. #strong[decompressfile]; also stops when the output would be larger than the free disk space of the destination. When it fails, no destination file is left.

 Files are processed in blocks, so their size is not limited by memory. The destination is written to a temporary file and replaced only when the operation succeeds.

 #strong[decompressfile]; without destination removes the '.gz' extension; a source name without this extension raises the error #strong[Nelson:io:gzip:destinationExpected];.

 #strong[fopen]; opens gzip data as a file identifier: the usual file functions read or write it block by block. A URL is downloaded to a temporary file first. A .gz file written this way appears under its name when #strong[fclose]; succeeds.

 Mode 'a' adds a new gzip member at the end of an existing .gz file: reading the file then returns the old data followed by the new data.

 #strong[tobytes]; finishes a writer opened with #strong[fopen(\[\], 'w')];, closes its identifier and returns the compressed bytes.

 Positioning is exact. Decoded bytes are kept in a temporary file: moving backward is slow only the first time.


== Bibliography

RFC 1952: GZIP file format specification version 4.3.

== Examples

Compress text in memory

``````matlab
text = repmat('gzip ', 1, 100);
packed = nelson.io.gzip.compress(text, 'Level', 9);
[numel(text), numel(packed)]
isequal(nelson.io.gzip.decompresstext(packed), text)
nelson.io.gzip.version()

``````

Compress a file and restore it

``````matlab
folder = tempname();
mkdir(folder);
source = fullfile(folder, 'gzip_example.txt');
filewrite(source, repmat(sprintf('line\n'), 1, 1000));
packed = nelson.io.gzip.compressfile(source)
delete(source);
restored = nelson.io.gzip.decompressfile(packed)
rmdir(folder, 's');

``````

Write, append and read a .gz file with file identifiers

``````matlab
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

``````

Write gzip data in memory

``````matlab
fid = nelson.io.gzip.fopen([], 'w');
fprintf(fid, '%d,%g\n', [1:3; (1:3) / 10]);
bytes = nelson.io.gzip.tobytes(fid);
fid = nelson.io.gzip.fopen(bytes);
C = textscan(fid, '%d,%f')
fclose(fid);

``````


== See also

#nlink(<file_archiver:gzip>)[gzip];, #nlink(<file_archiver:gunzip>)[gunzip];, #nlink(<file_archiver:nelson_io_zstd>)[nelson.io.zstd];, #nlink(<file_archiver:nelson_io_tar>)[nelson.io.tar];, #nlink(<stream_manager:fopen>)[fopen];, #nlink(<stream_manager:fread>)[fread];, #nlink(<stream_manager:textscan>)[textscan];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version, with MaxCompressionRatio option],
)

// Author: Allan CORNET
