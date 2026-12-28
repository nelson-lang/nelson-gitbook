# nelson.io.tar

Read and write tar entries without extracting files.

## 📝 Syntax

- t = nelson.io.tar.open(source)
- t = nelson.io.tar.open(filename, 'w')
- t = nelson.io.tar.open(filename, 'w', 'Compression', compression, 'Level', level)
- t = nelson.io.tar.open([], 'w')
- t = nelson.io.tar.open([], 'w', 'Compression', compression, 'Level', level)
- T = nelson.io.tar.entries(t)
- data = nelson.io.tar.read(t, name)
- data = nelson.io.tar.read(t, name, 'MaxSize', maxsize)
- txt = nelson.io.tar.readtext(t, name)
- txt = nelson.io.tar.readtext(t, name, 'Encoding', encoding, 'MaxSize', maxsize)
- nelson.io.tar.write(t, name, data)
- nelson.io.tar.write(t, name, data, 'Modified', when)
- names = nelson.io.tar.add(t, path)
- names = nelson.io.tar.add(t, path, entryname)
- fid = nelson.io.tar.fopen(t, name)
- fid = nelson.io.tar.fopen(t, name, permission)
- fid = nelson.io.tar.fopen(t, name, 'r', encoding, 'MaxSize', maxsize)
- filenames = nelson.io.tar.extract(t)
- filenames = nelson.io.tar.extract(t, outputfolder)
- filenames = nelson.io.tar.extract(t, outputfolder, 'MaxExtractedSize', maxextractedsize, 'MaxCompressionRatio', maxratio)
- bytes = nelson.io.tar.tobytes(t)
- nelson.io.tar.close(t)
- names = nelson.io.tar.compressions()

## 📥 Input argument

- source - archive to read: a file name (.tar, .tar.gz, .tgz, .tar.zst, .tar.xz, .tar.bz2, ...), a uint8 vector with the bytes of an archive, or an http/https URL.
- filename - a string: tar file to create (replaced if it exists).
- compression - 'auto' (default), 'none', 'gzip', 'zstd', 'xz', 'bzip2', 'lz4' or 'lzma'. With 'auto', a file name chooses the compression from its extension: .tar.gz or .tgz, .tar.zst or .tzst, .tar.xz or .txz, .tar.bz2, .tbz2 or .tbz, .tar.lz4, .tar.lzma or .tlz; any other name and an in-memory archive are not compressed. An unknown name raises <b>Nelson:io:tar:unknownCompression</b>.
- level - compression level: 0 to 9 for gzip, xz and lzma, 1 to 9 for bzip2 and lz4, 1 to 22 for zstd, -1 for the default of the method (default: -1). A wrong level raises <b>Nelson:io:tar:invalidLevel</b>.
- t - a nelson.io.TarArchive object.
- name, entryname - a string: entry name inside the archive, with '/' as folder separator.
- data - uint8 vector, character vector or string scalar (text is stored as UTF-8).
- when - a datetime: modification time stored for the entry (default: now).
- path - a string: file, or folder added with all its content.
- permission - 'r' (read, default) or 'w' (write a new entry).
- maxsize - largest accepted entry size in bytes (default: Inf).
- encoding - a character vector: text encoding used to decode the entry (default: 'UTF-8').
- outputfolder - a string: destination folder of extract (default: current folder).
- maxextractedsize - a nonnegative integer: largest total number of bytes extract may write (default: Inf, no limit).
- maxratio - a positive number: largest ratio of the file sizes to the archive size (default: Inf, no limit).

## 📤 Output argument

- t - a <b>nelson.io.TarArchive</b> handle object.
- T - a table with variables Name, Size, Modified, Mode, IsFolder and IsLink.
- data, bytes - uint8 row vectors.
- txt - a character row vector.
- names - for add: names of the added entries, folders end with '/'. For compressions: a string column with "none", "gzip" and "zstd" when available.
- filenames - names of the extracted files and folders.
- fid - a file identifier for fread, fgetl, fgets, fscanf, textscan, fwrite, fprintf, feof, ftell, fseek, frewind and fclose.

## 📄 Description


<b>nelson.io.tar</b> reads, writes and inspects tar archives entry by entry, on disk or in memory, without extracting them to files. 

An archive is written and read plain or compressed with gzip, zstd, xz, bzip2, lz4 or lzma. For reading, the compression is detected from the content, not from the name. A URL is downloaded to a temporary file first and can only be read. 

zstd and xz compress on several threads (see maxNumCompThreads). gzip output has no date in its header: the same entries give the same archive. 

Archives are written in ustar format. pax headers are added for long or non-ASCII names and for entries larger than 8 GiB. GNU long names are also read. 

<b>add</b> adds a file, or a folder with all its content, and returns the names of the new entries. 

<b>fopen</b> opens an entry as a file identifier. For writing, the data is kept in a temporary file and added to the archive when <b>fclose</b> is called. 

<b>extract</b> writes every entry under the output folder and restores dates. Execute permissions of entries are kept (the umask is applied), except on Windows. 

Unsafe entry names such as '../x' are refused, and nothing is written through a symbolic link. On Linux and macOS, a symbolic link is restored only when its target stays inside the destination folder. Other symbolic links, hard links, and all links on Windows are skipped and are not in the returned names. 

<b>extract</b> accepts 'MaxExtractedSize' and 'MaxCompressionRatio' like <b>untar</b>: the sizes in the tar headers are checked against these limits and the free disk space before anything is written. 

Ctrl+C stops a compression or an extraction and removes the partial archive or the file being written. 

A writer must be closed to be complete. <b>tobytes</b> closes an in-memory writer and returns its bytes. 

The functions are also methods of <b>nelson.io.TarArchive</b>: <b>t.read(name)</b> is <b>nelson.io.tar.read(t, name)</b>.

## 💡 Examples

Write and read an in-memory archive

```matlab
t = nelson.io.tar.open([], 'w', 'Compression', 'gzip');
nelson.io.tar.write(t, 'notes/hello.txt', 'Hello tar');
nelson.io.tar.write(t, 'data.bin', uint8(1:100));
bytes = nelson.io.tar.tobytes(t);
r = nelson.io.tar.open(bytes);
r.Compression
nelson.io.tar.entries(r)
nelson.io.tar.readtext(r, 'notes/hello.txt')
nelson.io.tar.close(r);

```
Archive a folder in a .tar.gz file, then extract it

```matlab
folder = tempname();
mkdir(fullfile(folder, 'data'));
filewrite(fullfile(folder, 'data', 'a.txt'), 'first file');
filewrite(fullfile(folder, 'data', 'b.txt'), 'second file');
filename = fullfile(folder, 'data.tar.gz');
t = nelson.io.tar.open(filename, 'w');
names = nelson.io.tar.add(t, fullfile(folder, 'data'))
nelson.io.tar.close(t);
r = nelson.io.tar.open(filename);
filenames = nelson.io.tar.extract(r, fullfile(folder, 'out'))
nelson.io.tar.close(r);
rmdir(folder, 's');

```
Read and write entries with file identifiers

```matlab
t = nelson.io.tar.open([], 'w');
fid = nelson.io.tar.fopen(t, 'table.csv', 'w');
fprintf(fid, '%d,%g\n', [1:3; (1:3) / 10]);
fclose(fid);
r = nelson.io.tar.open(nelson.io.tar.tobytes(t));
fid = nelson.io.tar.fopen(r, 'table.csv');
C = textscan(fid, '%d,%f')
fclose(fid);
nelson.io.tar.close(r);
nelson.io.tar.compressions()

```


## 🔗 See also

[nelson.io.TarArchive](../file_archiver/class_TarArchive.md), [tar](../file_archiver/tar.md), [untar](../file_archiver/untar.md), [nelson.io.gzip](../file_archiver/nelson_io_gzip.md), [nelson.io.zstd](../file_archiver/nelson_io_zstd.md), [nelson.io.zip](../file_archiver/nelson_io_zip.md), [textscan](../stream_manager/textscan.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
