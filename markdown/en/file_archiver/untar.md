# untar

Extract contents of tar file.

## 📝 Syntax

- filenames = untar(tarfilename)
- filenames = untar(tarfilename, outputfolder)
- filenames = untar(tarfilename, outputfolder, 'MaxExtractedSize', maxextractedsize)
- filenames = untar(tarfilename, outputfolder, 'MaxCompressionRatio', maxratio)
- filenames = untar(tarfilename, Name, Value)

## 📥 Input argument

- tarfilename - a string: tar archive file name or http/https URL.
- outputfolder - a character vector or string scalar: destination folder (default: current folder).
- maxextractedsize - a nonnegative integer: largest total number of bytes the extraction may write (default: Inf, no limit).
- maxratio - a positive number: the extraction is refused when the total size of the files is more than maxratio times the size of the archive file (default: Inf, no limit).

## 📤 Output argument

- filenames - a cell array of character vectors: names of the written files and folders.

## 📄 Description


<b>untar</b> extracts the content of a tar archive. 

Plain archives and archives compressed with gzip, zstd, xz, bzip2, lz4 or lzma are accepted: the compression is detected from the content, not from the name. 

A URL is downloaded to a temporary file first, which is deleted after extraction. 

Protection against decompression bombs: <b>MaxExtractedSize</b> limits the total size written (error <b>Nelson:file\_archiver:extractedSizeLimit</b>) and <b>MaxCompressionRatio</b> limits the total size of the files compared to the size of the compressed archive file (error <b>Nelson:file\_archiver:compressionRatioLimit</b>). An extraction larger than the free disk space of the destination is refused (error <b>Nelson:file\_archiver:notEnoughSpace</b>). These checks are done before anything is written. 

Unsafe entry names such as '../x' are refused, and nothing is written through a symbolic link. On Linux and macOS, a symbolic link is restored only when its target stays inside the destination folder. Other symbolic links, hard links, and all links on Windows are skipped and are not in the returned names. 

Dates are restored. Execute permissions of entries are kept (the umask is applied), except on Windows. 

Ctrl+C stops the extraction and removes the file being written.

## 💡 Example



```matlab
folder = tempname();
mkdir(fullfile(folder, 'data'));
filewrite(fullfile(folder, 'data', 'a.txt'), 'first file');
tarfilename = fullfile(folder, 'data.tar.zst');
tar(tarfilename, 'data', folder);
filenames = untar(tarfilename, fullfile(folder, 'out'))
rmdir(folder, 's');

```


## 🔗 See also

[tar](../file_archiver/tar.md), [nelson.io.tar](../file_archiver/nelson_io_tar.md), [gunzip](../file_archiver/gunzip.md), [unzip](../file_archiver/unzip.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version, with MaxExtractedSize and MaxCompressionRatio options |

<!--
## 👤 Author

Allan CORNET
-->
