#import "nelson_help.typ": *

= nelson.io.zip <file_archiver:nelson_io_zip>

Read and write ZIP entries without extracting files.

== Syntax

- #raw("z = nelson.io.zip.open(filename)");
- #raw("z = nelson.io.zip.open(filename, mode)");
- #raw("z = nelson.io.zip.open(filename, mode, 'Compression', method, 'Level', level)");
- #raw("z = nelson.io.zip.open(filename, 'r', 'Password', password)");
- #raw("z = nelson.io.zip.open(filename, mode, 'Password', password, 'Encryption', encryption)");
- #raw("z = nelson.io.zip.open(url)");
- #raw("z = nelson.io.zip.open(bytes)");
- #raw("z = nelson.io.zip.open([], 'w')");
- #raw("T = nelson.io.zip.entries(z)");
- #raw("data = nelson.io.zip.read(z, name)");
- #raw("data = nelson.io.zip.read(z, name, 'MaxSize', maxsize)");
- #raw("txt = nelson.io.zip.readtext(z, name)");
- #raw("txt = nelson.io.zip.readtext(z, name, 'Encoding', encoding, 'MaxSize', maxsize)");
- #raw("nelson.io.zip.write(z, name, data)");
- #raw("nelson.io.zip.write(z, name, data, 'Compression', method, 'Level', level, 'Modified', when)");
- #raw("names = nelson.io.zip.add(z, path)");
- #raw("names = nelson.io.zip.add(z, path, entryname)");
- #raw("fid = nelson.io.zip.fopen(z, name)");
- #raw("fid = nelson.io.zip.fopen(z, name, permission, encoding)");
- #raw("fid = nelson.io.zip.fopen(z, name, 'r', encoding, 'MaxSize', maxsize)");
- #raw("fid = nelson.io.zip.fopen(z, name, 'w', encoding, 'Compression', method, 'Level', level, 'Modified', when)");
- #raw("bytes = nelson.io.zip.tobytes(z)");
- #raw("nelson.io.zip.close(z)");
- #raw("methods = nelson.io.zip.compressions()");
- #raw("nelson.io.zip.remove(filename, names)");
- #raw("nelson.io.zip.rename(filename, oldnames, newnames)");

== Input argument

/ filename: a string: ZIP file name.
/ mode: 'r' (read, default), 'w' (new archive, replaces the file), 'a' (add entries to an existing archive) or 'x' (new archive, the file must not exist).
/ password: a character vector or string scalar: password used to read encrypted entries (mode 'r') or to encrypt the files written (modes 'w', 'a' and 'x').
/ encryption: 'aes256' (default), 'aes128' (WinZip AES) or 'zipcrypto' (traditional encryption, weak, only for old tools). Archives encrypted with 'aes192' can be read, but not written.
/ url: a string: http or https URL of a ZIP archive, opened in mode 'r'.
/ bytes: a uint8 vector: bytes of a ZIP archive held in memory.
/ z: a nelson.io.ZipArchive object.
/ name, entryname: a string: entry name inside the archive, with '\/' as folder separator.
/ data: uint8 vector, character vector or string scalar (text is stored as UTF-8).
/ path: a string: file, or folder added with its files and empty subfolders.
/ method: 'deflate' (default), 'store', 'zstd', 'xz', 'bzip2' or 'lzma'.
/ level: compression level from 0 to 9 for every method (default 6 for deflate). Level 0 stores the data. One level is used for the whole archive.
/ when: a datetime: modification time stored for the entry (default: now).
/ maxsize: largest accepted entry size in bytes (default: Inf). A larger entry is refused before decompression.
/ encoding: a character vector: text encoding used to decode the entry (default: 'UTF-8').
/ names, oldnames, newnames: string arrays of entry names.
/ permission: 'r' (read, default) or 'w' (write a new entry or .zst data).

== Output argument

/ T: a table with variables Name, Size, CompressedSize, Compression, Modified, IsFolder, CRC32 and Encrypted.
/ data: a uint8 row vector.
/ txt: a character row vector.
/ methods: a string array: compression methods available in this build.
/ fid: a file identifier for fread, fgetl, fgets, fscanf, textscan, fwrite, fprintf, feof, ftell, fseek, frewind, fsize and fclose.

== Description

#strong[nelson.io.zip]; reads, writes and inspects ZIP archives entry by entry, on disk or in memory, without extracting them to files.

 Entries compressed with store, deflate, zstd, xz, bzip2 or lzma are read transparently. Any other compression method (for example deflate64) is an error that names the method and the entry. Reading checks the size and the checksum of each entry. #strong[MaxSize]; protects against entries that expand far beyond what is expected.

 Encrypted entries (WinZip AES with 128, 192 or 256-bit keys, or traditional PKWARE encryption) are read with the #strong[Password]; given at opening; the #strong[Encrypted]; variable of #strong[entries]; tells which ones are. The password is used as UTF-8 text. A wrong password raises an error, and a changed AES entry fails its authentication code when it has been read to its end.

 An archive opened with mode 'w', 'a' or 'x' and a #strong[Password]; encrypts the files written afterwards by #strong[write];, #strong[add]; and #strong[fopen];. #strong[Encryption]; chooses the method: 'aes256' (default), 'aes128' or 'zipcrypto'. 'zipcrypto' is weak: use it only for old tools. Archives encrypted with 'aes192' are read, but writing with 'aes192' raises the error Nelson:io:zip:invalidArgument. Folders are not encrypted. #strong[Encryption]; without #strong[Password];, or in mode 'r', raises the error Nelson:io:zip:encryptionNeedsPassword. An unknown method raises the error Nelson:io:zip:unknownEncryption. A password that is not text raises the error Nelson:io:zip:invalidTextOption.

 #strong[open]; also accepts an http or https URL in mode 'r'. The archive is downloaded to a temporary file, which is deleted by #strong[close];.

 #strong[add]; compresses the files of a folder one after the other and writes them in order.

 New entries use deflate unless #strong[Compression]; is given for the archive (at opening) or for one entry. #strong[nelson.io.zip.compressions]; lists the methods of the running build. In the WebAssembly version, only store and deflate are available, and 'zipcrypto' is the only encryption method.

 The compression level applies to the whole archive: the first file written sets it. A later entry that asks for another level raises the error Nelson:io:zip:invalidArgument. When needed, give the level once, at opening: #strong[nelson.io.zip.open(filename, 'w', 'Level', 9)];.

 Files larger than 4 GB and archives with more than 65535 entries are written in ZIP64 format.

 A writer must be closed to be complete: #strong[close]; writes the central directory. #strong[tobytes]; closes an in-memory writer and returns its bytes.

 #strong[remove]; and #strong[rename]; rewrite a ZIP file: the entries they keep are decompressed and compressed again. They cannot keep encrypted entries (error). A name ending with '\/', or a name matching no entry but used as a folder, applies to every entry under that folder: #strong[rename(f, 'old', 'new')]; turns 'old\/a.txt' into 'new\/a.txt'.

 An archive opened with mode 'a' knows its existing entries: #strong[entries]; lists them, and #strong[write]; or #strong[add]; refuse a name already present. The archive is written again: existing entries are decompressed and compressed again into a temporary file, which replaces the original file at close. An archive with encrypted entries cannot be opened in mode 'a' (error Nelson:io:zip:invalidArgument).

 The functions are also methods of #strong[nelson.io.ZipArchive];: #strong[z.read(name)]; is #strong[nelson.io.zip.read(z, name)];.

 #strong[fopen]; opens an entry as a file identifier: the usual file functions read or write it block by block, without loading it in memory. #strong[fclose]; checks the checksum of a read entry and finishes a written one.

 Positioning is exact. Moving forward decompresses and skips the data; moving backward in a compressed entry reads it again from its start, which is slow for large entries.

 Several entries can be read at the same time. One entry at a time is written: until its identifier is closed, #strong[write];, #strong[add];, another #strong[fopen]; for writing and #strong[close]; raise an error. Deleting the archive object closes it when that entry ends, and fclose('all') finishes the entry.


== Examples

Write and read an in-memory archive

``````matlab
z = nelson.io.zip.open([], 'w');
z.write('notes/hello.txt', 'Hello ZIP');
z.write('data.bin', uint8(1:100), 'Compression', 'store');
bytes = nelson.io.zip.tobytes(z);
r = nelson.io.zip.open(bytes);
nelson.io.zip.entries(r)
nelson.io.zip.readtext(r, 'notes/hello.txt')
nelson.io.zip.close(r);

``````

Create an archive file, then append an entry

``````matlab
filename = [tempdir(), 'nelson_io_zip_example.zip'];
z = nelson.io.zip.open(filename, 'w');
nelson.io.zip.add(z, [modulepath('file_archiver'), '/etc/startup.m']);
nelson.io.zip.close(z);
z = nelson.io.zip.open(filename, 'a');
z.write('readme.txt', "appended");
z.close();
r = nelson.io.zip.open(filename);
r.entries().Name
r.close();

``````

Read and write entries with file identifiers

``````matlab
z = nelson.io.zip.open([], 'w');
fid = z.fopen('table.csv', 'w');
fprintf(fid, '%d,%g\n', [1:3; (1:3) / 10]);
fclose(fid);
r = nelson.io.zip.open(z.tobytes());
fid = r.fopen('table.csv');
C = textscan(fid, '%d,%f')
fclose(fid);
r.close();

``````

Write and read an encrypted archive

``````matlab
filename = [tempname(), '.zip'];
z = nelson.io.zip.open(filename, 'w', 'Password', 'secret', 'Encryption', 'aes256');
z.Encryption
z.write('notes/private.txt', 'Hidden text');
z.close();
r = nelson.io.zip.open(filename, 'r', 'Password', 'secret');
r.entries().Encrypted
r.readtext('notes/private.txt')
r.close();
delete(filename);

``````


== See also

#nlink(<file_archiver:zip>)[zip];, #nlink(<file_archiver:unzip>)[unzip];, #nlink(<file_archiver:nelson_io_zstd>)[nelson.io.zstd];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
  [2.0.0], [Encryption on write, URL source, xz, bzip2 and lzma compression added],
)

// Author: Allan CORNET
