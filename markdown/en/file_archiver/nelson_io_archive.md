# nelson.io.archive

Read and extract archives of many formats (7z, zip, tar, rar, iso, ...).

## 📝 Syntax

- a = nelson.io.archive.open(source)
- a = nelson.io.archive.open(source, 'Password', password)
- T = a.entries()
- data = a.read(name)
- data = a.read(name, 'MaxSize', maxsize)
- txt = a.readtext(name)
- txt = a.readtext(name, 'Encoding', encoding, 'MaxSize', maxsize)
- fid = a.fopen(name)
- filenames = a.extract()
- filenames = a.extract(outputfolder)
- filenames = a.extract(outputfolder, 'MaxExtractedSize', maxextractedsize, 'MaxCompressionRatio', maxratio)
- a.close()
- filenames = nelson.io.archive.extract(source)
- filenames = nelson.io.archive.extract(source, outputfolder)
- filenames = nelson.io.archive.extract(source, outputfolder, 'Password', password, 'MaxExtractedSize', maxextractedsize, 'MaxCompressionRatio', maxratio)

## 📥 Input argument

- source - archive to read: a file name, an http/https URL (downloaded first), or a uint8 vector with the bytes of an archive.
- password - a character vector or string scalar: password of encrypted ZIP entries (default: '').
- name - a string: entry name inside the archive, with '/' as folder separator.
- maxsize - largest accepted entry size in bytes (default: Inf).
- encoding - a character vector: text encoding used to decode the entry (default: 'UTF-8').
- outputfolder - a string: destination folder (default: current folder).
- maxextractedsize - a nonnegative integer: largest total number of bytes the extraction may write (default: Inf, no limit).
- maxratio - a positive number: largest ratio of the file sizes to the archive size (default: Inf, no limit).

## 📤 Output argument

- a - a <b>nelson.io.Archive</b> handle object.
- T - a table with variables Name, Size, Modified, Mode, IsFolder, IsLink and Encrypted.
- data - a uint8 row vector.
- txt - a character row vector.
- fid - a read-only file identifier for fread, fgetl, fgets, fscanf, textscan, feof, ftell, fseek, frewind and fclose.
- filenames - names of the extracted files and folders.

## 📄 Description


<b>nelson.io.archive.open</b> opens an archive for reading, whatever its format: 7z, zip, tar (plain or compressed), rar, rar5, iso9660, cpio, ar, cab, lha and xar. The format is found from the content, not from the name. 

The returned <b>nelson.io.Archive</b> object has the read-only properties <b>Source</b>, <b>Format</b> (name of the format found, for example "7-Zip" or "POSIX ustar format"), <b>Compression</b> ("none", "gzip", ...) and <b>IsOpen</b>. 

Methods: <b>entries</b> lists the entries, <b>read</b> and <b>readtext</b> return the content of one entry, <b>fopen</b> opens an entry as a read-only file identifier, <b>extract</b> writes all entries to a folder, and <b>close</b> closes the archive. 

<b>nelson.io.archive.extract</b> opens, extracts and closes an archive in one call. 

Encrypted ZIP entries (WinZip AES or traditional encryption) are decrypted with 'Password'. Encrypted 7z and rar entries are listed (Encrypted is true) but their data cannot be decrypted: the error <b>Nelson:io:archive:unsupportedEncryption</b> is raised. 

Reading an encrypted entry without password raises <b>Nelson:io:archive:encryptedEntry</b>, and a wrong password raises <b>Nelson:io:archive:wrongPassword</b>. A source that is not a supported archive raises <b>Nelson:io:archive:unknownFormat</b>. 

Extraction checks 'MaxExtractedSize' and 'MaxCompressionRatio' like <b>untar</b>. Unsafe names such as '../x' are refused, and nothing is written through a symbolic link. On Linux and macOS, a symbolic link is restored only when its target stays inside the destination folder. Other symbolic links, hard links, and all links on Windows are skipped and are not in the returned names. Dates are restored, and execute permissions are kept (umask applied), except on Windows. 

Ctrl+C stops an extraction and removes the file being written. 

Writing is not supported: use <b>nelson.io.zip</b> or <b>nelson.io.tar</b> to create archives.

## 💡 Example

Read and extract a .tar.xz archive

```matlab
folder = [tempdir(), createGUID()];
mkdir(folder);
filename = fullfile(folder, 'data.tar.xz');
t = nelson.io.tar.open(filename, 'w');
t.write('notes/hello.txt', 'Hello archive');
t.write('data.bin', uint8(1:100));
t.close();
a = nelson.io.archive.open(filename);
a.Format
a.Compression
T = a.entries()
a.readtext('notes/hello.txt')
filenames = a.extract(fullfile(folder, 'out'))
a.close();
filenames = nelson.io.archive.extract(filename, fullfile(folder, 'out2'))
rmdir(folder, 's');

```


## 🔗 See also

[nelson.io.tar](../file_archiver/nelson_io_tar.md), [nelson.io.zip](../file_archiver/nelson_io_zip.md), [untar](../file_archiver/untar.md), [unzip](../file_archiver/unzip.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
