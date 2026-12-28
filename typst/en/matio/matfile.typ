#import "nelson_help.typ": *

= matfile <matio:matfile>

Load and save parts of variables in a MAT-file.

== Syntax

- #raw("m = matfile(filename)");
- #raw("m = matfile(filename, 'Writable', isWritable)");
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

/ filename: character vector or string scalar: MAT-file name. Without extension, #raw(".mat"); is appended. A relative name is searched in the current folder, then on the search path.
/ isWritable: logical scalar: enables or disables saving through the object. Default is #raw("false"); for an existing file and #raw("true"); for a new file.
/ i1, ..., iN: one subscript per dimension: a positive integer, an increasing range with a constant step such as #raw("10:2:50");, or #raw(":");.
/ pattern1, ..., patternN: variable names, with the #raw("*"); wildcard, or #raw("'-regexp'"); followed by regular expressions.

== Output argument

/ m: #strong[nelson.io.MatFile]; handle object connected to the file.

== Description

#strong[matfile]; creates an object connected to a MAT-file. No data is read when the object is created. Variables of the file are accessed with the dot syntax, as fields of a structure.

 #strong[m.name]; loads the whole variable. #strong[m.name(i1, ..., iN)]; loads only the selected block. On Version 7.3 MAT-files, numeric and logical variables are read directly from the file, so a block of a large variable is read without loading the variable. Other classes, and files of older versions, load the whole variable before indexing it; older versions also emit the warning #strong[Nelson:matfile:wholeVariableLoad];.

 #strong[m.name \= value]; adds or replaces a variable. #strong[m.name(i1, ..., iN) \= value]; changes a block. On Version 7.3 MAT-files, a block inside a numeric, char or logical variable is written in place. A block outside the current size grows the variable, filled with zeros. A new variable is created with the class of the assigned value. #strong[m.name(i1, ..., iN) \= \[\]]; deletes the selected elements.

 When the file does not exist, it is created as a Version 7.3 MAT-file on the first assignment.

 The object has one property, #strong[Properties];, with two fields:

 

- #strong[Properties.Source:]; full path of the MAT-file (read-only).
- #strong[Properties.Writable:]; logical scalar, whether assignments are allowed. Rules for subscripts:

 

- Give a subscript for every dimension: linear indexing is not supported.
- Only #raw("()"); indexing is supported, with numeric subscripts. Ranges must increase with a constant step.
- Using #raw("end"); in a subscript loads the whole variable. Use #strong[size(m, name)]; to get the size without loading data.
- The assigned value must have the class of the variable, or another floating-point class for a floating-point variable, or another integer class for an integer variable. A complex value cannot be assigned into a real variable.
- A block of a sparse variable can be read but not assigned.
- String arrays, function handles and objects can be loaded or saved as a whole only. #strong[size];, #strong[who]; and #strong[whos]; inspect the file without loading the variables. Call them with function syntax, for example #raw("size(m, 'x')");.


== Bibliography

Thanks to MATIO library (http:\/\/sourceforge.net\/projects\/matio\/).

== Examples

Save blocks of a variable, then load a part of it.

``````matlab
filename = [tempname(), '.mat'];
m = matfile(filename)
m.savedVar(81:100, 81:100) = magic(20);
[nrows, ncols] = size(m, 'savedVar')
loadVar = m.savedVar(nrows - 19:nrows, 86:95)
``````

Mean of each column without loading the whole variable.

``````matlab
filename = [tempname(), '.mat'];
stocks = rand(1000, 4);
savemat(filename, 'stocks', '-v7.3');
m = matfile(filename);
[nrows, ncols] = size(m, 'stocks');
avgs = zeros(1, ncols);
for k = 1:ncols
  avgs(k) = mean(m.stocks(:, k));
end
avgs
``````

Enable write access to an existing file.

``````matlab
filename = [tempname(), '.mat'];
x = magic(4);
savemat(filename, 'x', '-v7.3');
m = matfile(filename);
m.Properties.Writable = true;
m.x(2, :) = [0 0 0 0];
m.y = 'new variable';
whos(m)
``````


== See also

#nlink(<matio:loadmat>)[loadmat];, #nlink(<matio:savemat>)[savemat];, #nlink(<matio:whosmat>)[whosmat];, #nlink(<matio:whomat>)[whomat];, #nlink(<hdf5:nh5file>)[nh5file];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET
