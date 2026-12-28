#import "nelson_help.typ": *

= fread <stream_manager:fread>

Read data in binary form to the file specified by the file descriptor fid.

== Syntax

- #raw("res = fread(fid)");
- #raw("res = fread(fid, sz, precision)");
- #raw("res = fread(fid, sz, precision, skip)");
- #raw("res = fread(fid, sz, precision, arch)");
- #raw("res = fread(fid, sz, precision, skip, arch)");
- #raw("[res, count] = fread(fid, sz, precision, skip, arch)");

== Input argument

/ fid: a file descriptor
/ sz: Dimensions of output array: scalar, \[m,n\] or \[m, Inf\]
/ precision: class read and class returned: 'source\=\>output', '\*source' (same class) or 'source' (returns double). Default: 'uint8' (double values).
/ skip: number of bytes to skip
/ arch: a string specifying the data format for the file.

== Output argument

/ res: values in the output class: a column vector, or an m-by-n array when sz is \[m,n\] or \[m, Inf\].
/ count: number of elements read into res.

== Description

Read data in binary form to the file specified by the file descriptor fid.

 supported architecture:

 #strong[native]; , #strong[n];: format of the current machine.

 #strong[ieee-be];, #strong[b];: IEEE big endian.

 #strong[ieee-le];, #strong[l];: IEEE little endian.

 characters encoding uses #strong[fopen]; parameter.

 Without '\=\>' or '\*', values are returned as double: fread(fid, 'int16') reads 2-byte integers and returns doubles, fread(fid, 'char') returns character codes. Use '\*char', 'char\=\>char' or 'uint8\=\>char' to get characters.


== Examples

``````matlab

A = rand(3,1)
fileID = fopen([tempdir(), 'doubledata.bin'],'w');
fwrite(fileID, A,'double');
fclose(fileID);

fileID = fopen([tempdir(), 'doubledata.bin'],'r');
R = fread(fileID, 'double')
fclose(fileID);

``````

``````matlab

fileID = fopen([tempdir(), 'uint16nine.bin'],'w');
fwrite(fileID,[1:9],'uint16');
fclose(fileID);

fileID = fopen([tempdir(), 'uint16nine.bin'],'r');
A = fread(fileID,[4,Inf],'uint16')
fclose(fileID);

``````


== See also

#nlink(<stream_manager:fopen>)[fopen];, #nlink(<stream_manager:fclose>)[fclose];, #nlink(<stream_manager:fwrite>)[fwrite];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], ['source\=\>output' reads the source class, 'source' alone returns double, results are columns.],
)

// Author: Allan CORNET
