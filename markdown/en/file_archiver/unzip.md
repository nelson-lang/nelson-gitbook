# unzip

Decompress zip file.

## 📝 Syntax

- res = unzip(zipname)
- res = unzip(zipname, rootdir)
- res = unzip(zipname, rootdir, 'MaxExtractedSize', maxextractedsize)
- res = unzip(zipname, rootdir, 'MaxCompressionRatio', maxratio)
- res = unzip(zipname, Name, Value)

## 📥 Input argument

- zipname - a string: zip archive filename, or http or https URL of a zip archive.
- rootdir - a character vector or string scalar: root path for the files to decompress.
- maxextractedsize - a nonnegative integer: largest total number of bytes the extraction may write (default: Inf, no limit).
- maxratio - a positive number: an entry whose uncompressed size is more than maxratio times its compressed size is refused. Entries of 1 MiB or less are never refused for their ratio (default: Inf, no limit).

## 📤 Output argument

- res - a cell array of character vectors containing the names of the files decompressed.

## 📄 Description


<b>unzip</b> extracts archived contents. Timestamps are preserved for each file. 

Archive attributes are not applied on Windows. On Linux and macOS, execute permissions of entries made on Unix are restored. 

A missing archive is an error and creates no destination folder. An entry with a wrong checksum is an error. 

Entries stored or compressed with deflate, zstd, xz, bzip2 or lzma (methods 0, 8, 93, 95, 12 and 14) are supported. In the WebAssembly version, only stored and deflate entries are supported. Any other compression method (for example deflate64, method 9) is an error that names the method and the entry. 

Protection against decompression bombs: an archive whose entries share the same bytes (overlapping entries) is always refused with the error <b>Nelson:io:zip:overlappingEntries</b>. An extraction whose total declared size is larger than the free disk space of the destination is refused with the error <b>Nelson:file\_archiver:notEnoughSpace</b>. 

<b>MaxExtractedSize</b> limits the total size written (error <b>Nelson:file\_archiver:extractedSizeLimit</b>). <b>MaxCompressionRatio</b> refuses entries that expand too much (error <b>Nelson:file\_archiver:compressionRatioLimit</b>). 

These checks use the sizes declared in the archive and are done before anything is written: when one fails, no file and no destination folder is created. While reading, an entry can never give more bytes than it declares. 

When <b>zipname</b> is an http or https URL, the archive is first downloaded to a temporary file. 

Ctrl+C stops the extraction and removes the file being written.

## 💡 Examples



```matlab
folder = [tempdir(), createGUID()];
mkdir(folder);
filewrite([folder, '/a.txt'], 'first file');
filewrite([folder, '/b.txt'], 'second file');
zip([tempdir(), 'test.zip'], folder);
r = unzip([tempdir(), 'test.zip'], [tempdir(), createGUID()])
```
Extract with limits against decompression bombs

```matlab
folder = [tempdir(), createGUID()];
mkdir(folder);
filewrite([folder, '/a.txt'], 'first file');
filewrite([folder, '/b.txt'], 'second file');
zip([tempdir(), 'test.zip'], folder);
r = unzip([tempdir(), 'test.zip'], [tempdir(), createGUID()], 'MaxExtractedSize', 1e9, 'MaxCompressionRatio', 1000)
```


## 🔗 See also

[zip](../file_archiver/zip.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | attributes not applied on Windows, execute permissions restored on Unix, checksum verified, http or https URL accepted, MaxExtractedSize and MaxCompressionRatio options, overlapping entries and free disk space checked, zstd, xz, bzip2 and lzma entries read. |

<!--
## 👤 Author

Allan CORNET
-->
