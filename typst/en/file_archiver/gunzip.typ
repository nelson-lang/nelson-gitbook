#import "nelson_help.typ": *

= gunzip <file_archiver:gunzip>

Decompress gzip files.

== Syntax

- #raw("filenames = gunzip(files)");
- #raw("filenames = gunzip(files, outputfolder)");
- #raw("filenames = gunzip(files, outputfolder, 'MaxExtractedSize', maxextractedsize)");
- #raw("filenames = gunzip(files, outputfolder, 'MaxCompressionRatio', maxratio)");
- #raw("filenames = gunzip(files, Name, Value)");

== Input argument

/ files: a character vector, a cell array of character vectors, or a string array: names of .gz files or folders, with wildcards '\*' and '?' allowed; or one http\/https URL.
/ outputfolder: a character vector or string scalar: folder of the decompressed files, created if needed.
/ maxextractedsize: a nonnegative integer: largest size in bytes of each decompressed file (default: Inf, no limit).
/ maxratio: a positive number: a file whose decompressed size is more than maxratio times the size of its .gz file is refused (default: Inf, no limit).

== Output argument

/ filenames: a cell array of character vectors: names of the written files.

== Description

#strong[gunzip]; decompresses each .gz file. The output name is the name of the .gz file without its '.gz' extension.

 Without output folder, each file is written next to its .gz file. A folder gives all the .gz files it contains; other files are ignored.

 A URL is downloaded to a temporary file first. Without output folder, the result is written in the current folder.

 Protection against decompression bombs: #strong[MaxExtractedSize]; limits the size of each decompressed file (error #strong[Nelson:io:gzip:tooLarge];), and #strong[MaxCompressionRatio]; is checked while decompressing. Writing stops with an error when the free disk space of the destination is not enough.

 Several gzip members put one after the other are decompressed as one file. A damaged file raises an error.

 Ctrl+C stops the decompression and removes the file being written.


== Example

``````matlab
folder = tempname();
mkdir(folder);
source = fullfile(folder, 'notes.txt');
filewrite(source, repmat(sprintf('line\n'), 1, 100));
packed = gzip(source)
filenames = gunzip(packed, fullfile(folder, 'out'))
isequal(fileread(filenames{1}), fileread(source))
rmdir(folder, 's');

``````


== See also

#nlink(<file_archiver:gzip>)[gzip];, #nlink(<file_archiver:nelson_io_gzip>)[nelson.io.gzip];, #nlink(<file_archiver:untar>)[untar];, #nlink(<file_archiver:unzip>)[unzip];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version, with MaxExtractedSize and MaxCompressionRatio options],
)

// Author: Allan CORNET
