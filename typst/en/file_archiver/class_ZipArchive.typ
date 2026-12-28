#import "nelson_help.typ": *

= nelson.io.ZipArchive <file_archiver:class_ZipArchive>

Open ZIP archive returned by nelson.io.zip.open.

== Syntax

- #raw("z = nelson.io.zip.open(filename, mode)");

== Output argument

/ z: a #strong[nelson.io.ZipArchive]; handle object.

== Description

#strong[nelson.io.ZipArchive]; keeps a ZIP archive open between calls.

 Read-only properties: #strong[Source]; (file name, empty for an in-memory archive), #strong[Mode];, #strong[Compression]; and #strong[Level]; (defaults of new entries), #strong[Encryption]; ("none", or the method used to encrypt the files written: "aes256", "aes128" or "zipcrypto") and #strong[IsOpen];. Archives encrypted with AES-192 can still be read.

 Methods: #strong[entries];, #strong[read];, #strong[readtext];, #strong[write];, #strong[add];, #strong[tobytes];, #strong[fopen]; and #strong[close];, with the same arguments as the #strong[nelson.io.zip]; functions without the first one.

 Displaying the object shows these properties. Deleting the object closes the archive.


== Example

``````matlab
z = nelson.io.zip.open([], 'w', 'Compression', 'store')
z.write('a.txt', 'abc');
z.IsOpen
bytes = z.tobytes();
z.IsOpen

``````


== See also

#nlink(<file_archiver:nelson_io_zip>)[nelson.io.zip];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
  [2.0.0], [Encryption property added],
)

// Author: Allan CORNET
