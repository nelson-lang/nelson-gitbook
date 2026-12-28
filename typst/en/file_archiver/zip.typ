#import "nelson_help.typ": *

= zip <file_archiver:zip>

Compress files into zip file.

== Syntax

- #raw("res = zip(zipname, files)");
- #raw("res = zip(zipname, files, rootdir)");

== Input argument

/ zipname: a string: zip archive destination file. '.zip' is added only when the name has no extension; any other extension (for example '.nlx' or '.fmu') is kept.
/ files: a character vector, a cell array of character vectors, or a string array: Names of files or folders to compress.
/ rootdir: a character vector or string scalar: root path for the files to compress. Relative names in files are found and stored relative to rootdir, with or without a trailing '\/'.

== Output argument

/ res: a cell array of character vectors containing the names of the files included in zip archive.

== Description

#strong[zip]; compress files and directories into zip archive.

 Names can use the wildcards '\*' (any characters) and '?' (one character).

 An absolute name is stored relative to its parent folder: 'C:\/data\/a.txt' gives 'a.txt', and the folder 'C:\/data' gives 'data\/...' entries.

 If an error occurs, the partial archive is deleted.

 A folder adds its files and its empty subfolders; only empty folders get their own entry, and they are listed without a trailing '\/'. A wildcard that matches a folder adds its contents.

 Each entry keeps the modification time of its file.

 Files larger than 4 GB and archives with more than 65535 entries are written in ZIP64 format.

 Files are compressed one after the other and written in order.

 Ctrl+C stops the compression and removes the partial archive.


== Example

``````matlab
folder = [tempdir(), createGUID()];
mkdir(folder);
filewrite([folder, '/a.txt'], 'first file');
filewrite([folder, '/b.txt'], 'second file');
zip([tempdir(), 'test.zip'], folder)

``````


== See also

#nlink(<file_archiver:unzip>)[unzip];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], ['.zip' added to an archive name without extension, entry names relative to rootdir or to the parent folder of absolute names.],
)

// Author: Allan CORNET
