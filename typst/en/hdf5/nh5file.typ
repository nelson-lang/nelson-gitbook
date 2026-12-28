#import "nelson_help.typ": *

= nh5file <hdf5:nh5file>

Load and save parts of variables in a .nh5 file.

== Syntax

- #raw("m = nh5file(filename)");
- #raw("m = nh5file(filename, 'Writable', isWritable)");
- #raw("value = m.name");
- #raw("value = m.name(i1, ..., iN)");
- #raw("m.name = value");
- #raw("m.name(i1, ..., iN) = value");
- #raw("sz = size(m, name)");
- #raw("[d1, ..., dN] = size(m, name)");
- #raw("d = size(m, name, dim)");
- #raw("names = who(m, pattern1, ..., patternN)");
- #raw("info = whos(m, pattern1, ..., patternN)");

== Input argument

/ filename: character vector or string scalar: .nh5 file name. Without extension, #raw(".nh5"); is appended. A relative name is searched in the current folder, then on the search path.
/ isWritable: logical scalar: enables or disables saving through the object. Default is #raw("false"); for an existing file and #raw("true"); for a new file.
/ i1, ..., iN: one subscript per dimension: a positive integer, an increasing range with a constant step such as #raw("10:2:50");, or #raw(":");.
/ pattern1, ..., patternN: variable names, with the #raw("*"); wildcard, or #raw("'-regexp'"); followed by regular expressions.

== Output argument

/ m: #strong[nelson.io.Nh5File]; handle object connected to the file.

== Description

#strong[nh5file]; creates an object connected to a .nh5 file. No data is read when the object is created. Variables of the file are accessed with the dot syntax, as fields of a structure.

 #strong[m.name]; loads the whole variable. #strong[m.name(i1, ..., iN)]; loads only the selected block: numeric, char and logical variables are read directly from the file, so a block of a large variable is read without loading the variable. Other classes load the whole variable before indexing it.

 Compressed variables are saved in chunks of at most 512 KB, and a block reads only the chunks it crosses. Files saved by older versions hold each compressed variable in a single chunk: blocks are still read and written correctly, but each access decompresses the whole variable. Save such a file again to split it into chunks.

 #strong[m.name \= value]; adds or replaces a variable. #strong[m.name(i1, ..., iN) \= value]; changes a block. A block inside a numeric, char or logical variable is written in place. A block outside the current size grows the variable, filled with zeros. A new variable is created with the class of the assigned value. #strong[m.name(i1, ..., iN) \= \[\]]; deletes the selected elements.

 When the file does not exist, it is created as a .nh5 file on the first assignment.

 The object has one property, #strong[Properties];, with two fields:

 

- #strong[Properties.Source:]; full path of the .nh5 file (read-only).
- #strong[Properties.Writable:]; logical scalar, whether assignments are allowed. Rules for subscripts:

 

- Give a subscript for every dimension: linear indexing is not supported.
- Only #raw("()"); indexing is supported, with numeric subscripts. Ranges must increase with a constant step.
- Using #raw("end"); in a subscript loads the whole variable. Use #strong[size(m, name)]; to get the size without loading data.
- The assigned value must have the class of the variable, or another floating-point class for a floating-point variable, or another integer class for an integer variable. A complex value cannot be assigned into a real variable.
- A block of a sparse variable can be read but not assigned.
- String arrays, function handles and objects can be loaded or saved as a whole only. #strong[size];, #strong[who]; and #strong[whos]; inspect the file without loading the variables. Call them with function syntax, for example #raw("size(m, 'x')");.


== Examples

Save blocks of a variable, then load a part of it.

``````matlab
filename = [tempname(), '.nh5'];
m = nh5file(filename)
m.savedVar(81:100, 81:100) = magic(20);
[nrows, ncols] = size(m, 'savedVar')
loadVar = m.savedVar(nrows - 19:nrows, 86:95)
``````

Mean of each column without loading the whole variable.

``````matlab
filename = [tempname(), '.nh5'];
stocks = rand(1000, 4);
savenh5(filename, 'stocks');
m = nh5file(filename);
[nrows, ncols] = size(m, 'stocks');
avgs = zeros(1, ncols);
for k = 1:ncols
  avgs(k) = mean(m.stocks(:, k));
end
avgs
``````

Enable write access to an existing file.

``````matlab
filename = [tempname(), '.nh5'];
x = magic(4);
savenh5(filename, 'x');
m = nh5file(filename);
m.Properties.Writable = true;
m.x(2, :) = [0 0 0 0];
m.y = 'new variable';
whos(m)
``````


== See also

#nlink(<hdf5:loadnh5>)[loadnh5];, #nlink(<hdf5:savenh5>)[savenh5];, #nlink(<hdf5:whosnh5>)[whosnh5];, #nlink(<hdf5:whonh5>)[whonh5];, #nlink(<matio:matfile>)[matfile];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
