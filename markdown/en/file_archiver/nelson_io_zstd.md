# nelson.io.zstd

Compress and decompress Zstandard data and .zst files.

## 📝 Syntax

- bytes = nelson.io.zstd.compress(data)
- bytes = nelson.io.zstd.compress(data, 'Level', level)
- bytes = nelson.io.zstd.compress(data, 'Level', level, 'Workers', workers)
- data = nelson.io.zstd.decompress(bytes)
- data = nelson.io.zstd.decompress(bytes, 'MaxSize', maxsize)
- data = nelson.io.zstd.decompress(bytes, 'MaxSize', maxsize, 'MaxCompressionRatio', maxratio)
- txt = nelson.io.zstd.decompresstext(bytes)
- txt = nelson.io.zstd.decompresstext(bytes, 'Encoding', encoding, 'MaxSize', maxsize)
- txt = nelson.io.zstd.decompresstext(bytes, 'MaxCompressionRatio', maxratio)
- destination = nelson.io.zstd.compressfile(source)
- destination = nelson.io.zstd.compressfile(source, destination, 'Level', level)
- destination = nelson.io.zstd.compressfile(source, destination, 'Level', level, 'Workers', workers)
- destination = nelson.io.zstd.decompressfile(source)
- destination = nelson.io.zstd.decompressfile(source, destination, 'MaxSize', maxsize)
- destination = nelson.io.zstd.decompressfile(source, destination, 'MaxSize', maxsize, 'MaxCompressionRatio', maxratio)
- fid = nelson.io.zstd.fopen(source)
- fid = nelson.io.zstd.fopen(source, 'r', encoding, 'MaxSize', maxsize)
- fid = nelson.io.zstd.fopen(source, 'w', encoding, 'Level', level)
- fid = nelson.io.zstd.fopen(source, 'w', encoding, 'Level', level, 'Workers', workers)
- fid = nelson.io.zstd.fopen(filename, 'w', 'Seekable', true)
- fid = nelson.io.zstd.fopen(filename, 'a')
- bytes = nelson.io.zstd.tobytes(fid)
- tf = nelson.io.zstd.isavailable()
- v = nelson.io.zstd.version()

## 📥 Input argument

- data - uint8 vector, character vector or string scalar (text is compressed as UTF-8).
- bytes - a uint8 vector: one or more Zstandard frames.
- level - compression level: 1 (fast) to 22 (small), negative values for faster compression, 0 for the default (3).
- workers - 'auto' or an integer from 0 to 256: number of compression threads. 'auto' (default for compress and compressfile) uses the computational threads (see maxNumCompThreads) when the data is 4 MiB or more. Writers opened with fopen use one thread unless Workers is given.
- seekable - a logical: true writes the seekable Zstandard format (default: false). Only with 'w'.
- maxsize - largest accepted decompressed size in bytes (default: Inf).
- maxratio - a positive number: data whose decompressed size is more than maxratio times its compressed size raises an error (default: Inf, no limit).
- encoding - a character vector: text encoding used to decode the data (default: 'UTF-8').
- source, destination - strings: file names. By default compressfile adds '.zst' and decompressfile removes it.
- source - file name, http or https URL (read only), uint8 bytes to read, or [] to write in memory.
- permission - 'r' (read, default), 'w' (write) or 'a' (append a new frame to a file).

## 📤 Output argument

- bytes, data - uint8 row vectors.
- txt - a character vector: decompressed text.
- destination - a character vector: name of the written file.
- tf - a logical: true when this build has the zstd library.
- v - a string: version of the zstd library, empty when it is not available.
- fid - a file identifier for fread, fgetl, fgets, fscanf, textscan, fwrite, fprintf, feof, ftell, fseek, frewind, fsize and fclose.

## 📄 Description


<b>nelson.io.zstd</b> compresses and decompresses data with Zstandard, in memory or between files. 

Compression writes one frame with a content checksum. Decompression reads every frame of the input, checks the checksums, and stops with an error on truncated or damaged data. 

<b>decompresstext</b> decodes the decompressed bytes as text, like <b>nelson.io.zip.readtext</b> for a ZIP entry. 

<b>MaxSize</b> protects against data that expands far beyond what is expected. 

<b>MaxCompressionRatio</b> is checked while decompressing with <b>decompress</b>, <b>decompresstext</b> and <b>decompressfile</b>. <b>decompressfile</b> also stops when the output would be larger than the free disk space of the destination. When it fails, no destination file is left. 

Files are processed in blocks, so their size is not limited by memory. The destination is written to a temporary file and replaced only when the operation succeeds. 

Zstandard is available when Nelson is built with the zstd library; otherwise every function except <b>isavailable</b> and <b>version</b> raises an error. 

<b>fopen</b> opens Zstandard data as a file identifier: the usual file functions read or write it block by block. A .zst file written this way appears under its name when <b>fclose</b> succeeds. 

<b>tobytes</b> finishes a writer opened with <b>fopen([], 'w')</b>, closes its identifier and returns the compressed bytes. 

Positioning is exact. The first move backward reads the data again from its start. The decoded bytes are kept in a temporary file, so the next moves backward are fast. <b>fscanf</b> reads this cache directly. <b>fsize</b> reads the data once when its size is not stored in the frame header. 

<b>Workers</b> compresses with several threads. The output is still a standard Zstandard frame. A bad value raises the error Nelson:io:zstd:invalidWorkers. 

<b>fopen(filename, 'a')</b> adds a new frame at the end of an existing .zst file. The file must be empty, missing, or contain Zstandard data; otherwise the error is Nelson:io:zstd:invalidData. Reading returns the content of all frames in sequence. 

<b>fopen(filename, 'w', 'Seekable', true)</b> writes the seekable Zstandard format: independent frames of 1 MiB, followed by a seek table stored in a skippable frame. Seekable data is read with random access: <b>fseek</b> decodes only the frame that holds the target, and the size is known without decoding. Usual zstd tools still read these files. <b>Seekable</b> cannot be used with 'a' (error Nelson:io:zstd:seekableAppend). 

The source of <b>fopen</b> can be an http or https URL. The data is downloaded first and can only be read; a write mode raises the error Nelson:io:urlReadOnly. 

<b>tobytes</b> on an identifier that is not an in-memory writer raises the error Nelson:io:notMemoryWriter.

## 💡 Examples

Compress text in memory

```matlab
if nelson.io.zstd.isavailable()
  text = repmat('Zstandard ', 1, 100);
  packed = nelson.io.zstd.compress(text, 'Level', 9);
  [numel(text), numel(packed)]
  isequal(nelson.io.zstd.decompresstext(packed), text)
end

```
Compress a file

```matlab
if nelson.io.zstd.isavailable()
  source = [tempdir(), 'zstd_example.txt'];
  filewrite(source, repmat(sprintf('line\n'), 1, 1000));
  packed = nelson.io.zstd.compressfile(source)
  restored = nelson.io.zstd.decompressfile(packed, [tempdir(), 'zstd_example_restored.txt'])
end

```
Write and read Zstandard data with file identifiers

```matlab
if nelson.io.zstd.isavailable()
  fid = nelson.io.zstd.fopen([], 'w');
  fprintf(fid, 'line %d\n', 1:3);
  bytes = nelson.io.zstd.tobytes(fid);
  fid = nelson.io.zstd.fopen(bytes);
  first = fgetl(fid)
  rest = fread(fid, '*char')'
  fclose(fid);
end

```
Append frames and write seekable data

```matlab
if nelson.io.zstd.isavailable()
  filename = [tempname(), '.zst'];
  fid = nelson.io.zstd.fopen(filename, 'w');
  fprintf(fid, 'first frame
');
  fclose(fid);
  fid = nelson.io.zstd.fopen(filename, 'a');
  fprintf(fid, 'second frame
');
  fclose(fid);
  fid = nelson.io.zstd.fopen(filename);
  txt = fread(fid, '*char')'
  fclose(fid);
  delete(filename);
  data = uint8(mod(1:3000000, 251));
  fid = nelson.io.zstd.fopen(filename, 'w', 'Seekable', true, 'Workers', 'auto');
  fwrite(fid, data);
  fclose(fid);
  fid = nelson.io.zstd.fopen(filename);
  fseek(fid, 2500000, 'bof');
  value = fread(fid, 4, 'uint8=>uint8')'
  fclose(fid);
  delete(filename);
end

```


## 🔗 See also

[nelson.io.zip](../file_archiver/nelson_io_zip.md), [nelson.io.gzip](../file_archiver/nelson_io_gzip.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |
| 2.0.0   | Workers, Seekable, mode 'a' and MaxCompressionRatio added |

<!--
## 👤 Author

Allan CORNET
-->
