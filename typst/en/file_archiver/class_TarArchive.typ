#import "nelson_help.typ": *

= nelson.io.TarArchive <file_archiver:class_TarArchive>

Open tar archive returned by nelson.io.tar.open.

== Syntax

- #raw("t = nelson.io.tar.open(source)");
- #raw("t = nelson.io.tar.open(filename, mode)");

== Output argument

/ t: a #strong[nelson.io.TarArchive]; handle object.

== Description

#strong[nelson.io.TarArchive]; keeps a tar archive open between calls.

 Read-only properties: #strong[Source]; (file name or URL, empty for an in-memory archive), #strong[Mode]; ("r" or "w"), #strong[Compression]; ("none", "gzip", "zstd", "xz", "bzip2", "lz4" or "lzma"), #strong[Level]; and #strong[IsOpen];.

 Methods: #strong[entries];, #strong[read];, #strong[readtext];, #strong[write];, #strong[add];, #strong[fopen];, #strong[extract];, #strong[tobytes]; and #strong[close];, with the same arguments as the #strong[nelson.io.tar]; functions without the first one.

 #strong[t.extract(outputfolder, Name, Value)]; accepts the options #strong[MaxExtractedSize]; (largest total number of bytes written) and #strong[MaxCompressionRatio]; (largest ratio between the total size of the files and the size of the archive file), both Inf by default, like #strong[untar];. These limits and the free disk space of the destination are checked before anything is written.

 The 'Compression' and 'Level' options of #strong[nelson.io.tar.open]; choose how a writer compresses. Levels are 0 to 9 for gzip, xz and lzma, 1 to 9 for bzip2 and lz4, 1 to 22 for zstd, and -1 for the default of the method. zstd and xz compress on several threads (see maxNumCompThreads).

 #strong[extract]; restores dates and keeps execute permissions (umask applied), except on Windows. On Linux and macOS, a symbolic link is restored only when its target stays inside the destination folder; other links, hard links, and all links on Windows are skipped. '..' names and writing through symbolic links are refused.

 #strong[entries]; returns a table with Name, Size, Modified (a datetime), Mode (unix permission bits as a double), IsFolder and IsLink.

 Displaying the object shows these properties. Deleting the object closes the archive; when an entry is still written through a file identifier, the archive is closed when that identifier is closed.


== Example

``````matlab
t = nelson.io.tar.open([], 'w', 'Compression', 'gzip')
t.write('a.txt', 'abc');
t.IsOpen
bytes = t.tobytes();
t.IsOpen
r = nelson.io.tar.open(bytes);
T = r.entries()
r.readtext('a.txt')
r.close();

``````


== See also

#nlink(<file_archiver:nelson_io_tar>)[nelson.io.tar];, #nlink(<file_archiver:class_ZipArchive>)[nelson.io.ZipArchive];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version, with MaxExtractedSize and MaxCompressionRatio options for extract],
)

// Author: Allan CORNET
