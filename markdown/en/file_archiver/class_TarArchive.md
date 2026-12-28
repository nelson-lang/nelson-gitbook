# nelson.io.TarArchive

Open tar archive returned by nelson.io.tar.open.

## 📝 Syntax

- t = nelson.io.tar.open(source)
- t = nelson.io.tar.open(filename, mode)

## 📤 Output argument

- t - a <b>nelson.io.TarArchive</b> handle object.

## 📄 Description


<b>nelson.io.TarArchive</b> keeps a tar archive open between calls. 

Read-only properties: <b>Source</b> (file name or URL, empty for an in-memory archive), <b>Mode</b> ("r" or "w"), <b>Compression</b> ("none", "gzip", "zstd", "xz", "bzip2", "lz4" or "lzma"), <b>Level</b> and <b>IsOpen</b>. 

Methods: <b>entries</b>, <b>read</b>, <b>readtext</b>, <b>write</b>, <b>add</b>, <b>fopen</b>, <b>extract</b>, <b>tobytes</b> and <b>close</b>, with the same arguments as the <b>nelson.io.tar</b> functions without the first one. 

<b>t.extract(outputfolder, Name, Value)</b> accepts the options <b>MaxExtractedSize</b> (largest total number of bytes written) and <b>MaxCompressionRatio</b> (largest ratio between the total size of the files and the size of the archive file), both Inf by default, like <b>untar</b>. These limits and the free disk space of the destination are checked before anything is written. 

The 'Compression' and 'Level' options of <b>nelson.io.tar.open</b> choose how a writer compresses. Levels are 0 to 9 for gzip, xz and lzma, 1 to 9 for bzip2 and lz4, 1 to 22 for zstd, and -1 for the default of the method. zstd and xz compress on several threads (see maxNumCompThreads). 

<b>extract</b> restores dates and keeps execute permissions (umask applied), except on Windows. On Linux and macOS, a symbolic link is restored only when its target stays inside the destination folder; other links, hard links, and all links on Windows are skipped. '..' names and writing through symbolic links are refused. 

<b>entries</b> returns a table with Name, Size, Modified (a datetime), Mode (unix permission bits as a double), IsFolder and IsLink. 

Displaying the object shows these properties. Deleting the object closes the archive; when an entry is still written through a file identifier, the archive is closed when that identifier is closed.

## 💡 Example



```matlab
t = nelson.io.tar.open([], 'w', 'Compression', 'gzip')
t.write('a.txt', 'abc');
t.IsOpen
bytes = t.tobytes();
t.IsOpen
r = nelson.io.tar.open(bytes);
T = r.entries()
r.readtext('a.txt')
r.close();

```


## 🔗 See also

[nelson.io.tar](../file_archiver/nelson_io_tar.md), [nelson.io.ZipArchive](../file_archiver/class_ZipArchive.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version, with MaxExtractedSize and MaxCompressionRatio options for extract |

<!--
## 👤 Author

Allan CORNET
-->
