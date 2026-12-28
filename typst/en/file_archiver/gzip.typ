#import "nelson_help.typ": *

= gzip <file_archiver:gzip>

Compress files into gzip files.

== Syntax

- #raw("filenames = gzip(files)");
- #raw("filenames = gzip(files, outputfolder)");

== Input argument

/ files: a character vector, a cell array of character vectors, or a string array: names of files or folders to compress. Wildcards '\*' and '?' are allowed.
/ outputfolder: a character vector or string scalar: folder of the .gz files, created if needed.

== Output argument

/ filenames: a cell array of character vectors: names of the written .gz files.

== Description

#strong[gzip]; compresses each file into its own gzip file named after it with '.gz' added.

 Without output folder, each .gz file is written next to its file. The original files are kept.

 A folder is compressed recursively, file by file.

 When no file matches, the error #strong[Nelson:gzip:fileNotFound]; is raised.

 Ctrl+C stops the compression and removes the partial .gz file.


== Example

``````matlab
folder = tempname();
mkdir(folder);
filewrite(fullfile(folder, 'a.txt'), repmat('a', 1, 1000));
filewrite(fullfile(folder, 'b.txt'), repmat('b', 1, 1000));
filenames = gzip(fullfile(folder, '*.txt'), fullfile(folder, 'packed'))
restored = gunzip(fullfile(folder, 'packed'), fullfile(folder, 'restored'))
rmdir(folder, 's');

``````


== See also

#nlink(<file_archiver:gunzip>)[gunzip];, #nlink(<file_archiver:nelson_io_gzip>)[nelson.io.gzip];, #nlink(<file_archiver:tar>)[tar];, #nlink(<file_archiver:zip>)[zip];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
